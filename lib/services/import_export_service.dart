import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import '../models/prompt.dart';
import '../database/database_helper.dart';

class ImportExportService {
  static final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  static Future<void> exportPrompts() async {
    try {
      final prompts = await _databaseHelper.getAllPrompts();
      
      final exportData = {
        'version': '1.0',
        'exportDate': DateTime.now().toIso8601String(),
        'prompts': prompts.map((p) => p.toMap()).toList(),
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(exportData);
      
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Save prompts export',
        fileName: 'prompts_export_${DateTime.now().millisecondsSinceEpoch}.json',
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result != null) {
        final file = File(result);
        await file.writeAsString(jsonString);
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<int> importPrompts() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        dialogTitle: 'Select prompts file to import',
      );

      if (result == null || result.files.isEmpty) {
        return 0;
      }

      final file = File(result.files.single.path!);
      final jsonString = await file.readAsString();
      final Map<String, dynamic> importData = json.decode(jsonString);

      if (!importData.containsKey('prompts')) {
        throw Exception('Invalid import file format');
      }

      final List<dynamic> promptsData = importData['prompts'];
      int importedCount = 0;

      for (final promptData in promptsData) {
        try {
          final prompt = Prompt.fromMap(promptData);
          
          final existingPrompt = await _databaseHelper.getPrompt(prompt.id);
          if (existingPrompt == null) {
            await _databaseHelper.createPrompt(prompt);
            importedCount++;
          } else {
            if (prompt.updatedAt.isAfter(existingPrompt.updatedAt)) {
              await _databaseHelper.updatePrompt(prompt);
              importedCount++;
            }
          }
        } catch (e) {
          // Silently skip failed imports
        }
      }

      return importedCount;
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> exportToMarkdown() async {
    try {
      final prompts = await _databaseHelper.getAllPrompts();
      
      final StringBuffer markdown = StringBuffer();
      markdown.writeln('# Prompt Collection');
      markdown.writeln('\nExported on: ${DateTime.now().toLocal()}');
      markdown.writeln('\nTotal prompts: ${prompts.length}\n');
      
      final Map<String, List<Prompt>> promptsByCategory = {};
      for (final prompt in prompts) {
        promptsByCategory.putIfAbsent(prompt.category, () => []).add(prompt);
      }
      
      for (final entry in promptsByCategory.entries) {
        markdown.writeln('\n## ${entry.key}');
        
        for (final prompt in entry.value) {
          markdown.writeln('\n### ${prompt.title}');
          
          if (prompt.tags.isNotEmpty) {
            markdown.writeln('\n**Tags:** ${prompt.tags.join(', ')}');
          }
          
          markdown.writeln('\n```');
          markdown.writeln(prompt.content);
          markdown.writeln('```');
        }
      }
      
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Save prompts as Markdown',
        fileName: 'prompts_${DateTime.now().millisecondsSinceEpoch}.md',
        type: FileType.custom,
        allowedExtensions: ['md'],
      );

      if (result != null) {
        final file = File(result);
        await file.writeAsString(markdown.toString());
      }
    } catch (e) {
      rethrow;
    }
  }
}