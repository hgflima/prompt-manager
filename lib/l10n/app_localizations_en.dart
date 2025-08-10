// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Prompt Manager';

  @override
  String get allPrompts => 'All Prompts';

  @override
  String get favorites => 'Favorites';

  @override
  String get favoritePrompts => 'Favorite Prompts';

  @override
  String get categories => 'Categories';

  @override
  String get searchPrompts => 'Search prompts...';

  @override
  String get noPromptsYet => 'No prompts yet';

  @override
  String get clickToAddFirst => 'Click the + button to add your first prompt';

  @override
  String get newPrompt => 'New Prompt';

  @override
  String get editPrompt => 'Edit Prompt';

  @override
  String get title => 'Title';

  @override
  String get enterTitle => 'Enter prompt title';

  @override
  String get pleaseEnterTitle => 'Please enter a title';

  @override
  String get category => 'Category';

  @override
  String get enterCategory =>
      'Enter category (e.g., Coding, Writing, Analysis)';

  @override
  String get general => 'General';

  @override
  String get tags => 'Tags';

  @override
  String get enterTags => 'Enter tags separated by commas';

  @override
  String get promptContent => 'Prompt Content';

  @override
  String get enterPromptContent => 'Enter your prompt here...';

  @override
  String get pleaseEnterContent => 'Please enter prompt content';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get update => 'Update';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get deletePrompt => 'Delete Prompt';

  @override
  String deletePromptConfirmation(String title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get copyToClipboard => 'Copy to clipboard';

  @override
  String get toggleFavorite => 'Toggle favorite';

  @override
  String get promptCopied => 'Prompt copied to clipboard';

  @override
  String get importExport => 'Import/Export';

  @override
  String get importPrompts => 'Import Prompts';

  @override
  String get exportPromptsJson => 'Export Prompts (JSON)';

  @override
  String get exportAsMarkdown => 'Export as Markdown';

  @override
  String importedPrompts(int count) {
    return 'Imported $count prompts';
  }

  @override
  String get promptsExportedSuccessfully => 'Prompts exported successfully';

  @override
  String get exportedToMarkdown => 'Exported to Markdown';

  @override
  String error(String message) {
    return 'Error: $message';
  }

  @override
  String failedToExportPrompts(String error) {
    return 'Failed to export prompts: $error';
  }

  @override
  String failedToImportPrompts(String error) {
    return 'Failed to import prompts: $error';
  }

  @override
  String failedToExportToMarkdown(String error) {
    return 'Failed to export to Markdown: $error';
  }

  @override
  String get invalidImportFileFormat => 'Invalid import file format';

  @override
  String get promptCollection => 'Prompt Collection';

  @override
  String exportedOn(String date) {
    return 'Exported on: $date';
  }

  @override
  String totalPrompts(int count) {
    return 'Total prompts: $count';
  }

  @override
  String get dateFormat => 'MMM d, yyyy';
}
