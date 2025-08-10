import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../models/prompt.dart';
import '../providers/prompt_provider.dart';

class PromptFormScreen extends StatefulWidget {
  final Prompt? prompt;

  const PromptFormScreen({super.key, this.prompt});

  @override
  State<PromptFormScreen> createState() => _PromptFormScreenState();
}

class _PromptFormScreenState extends State<PromptFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _categoryController;
  late TextEditingController _tagsController;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.prompt?.title ?? '');
    _contentController = TextEditingController(text: widget.prompt?.content ?? '');
    _categoryController = TextEditingController(text: widget.prompt?.category ?? 'General');
    _tagsController = TextEditingController(text: widget.prompt?.tags.join(', ') ?? '');
    _isFavorite = widget.prompt?.isFavorite ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _categoryController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(widget.prompt == null ? AppLocalizations.of(context)!.newPrompt : AppLocalizations.of(context)!.editPrompt),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.star : Icons.star_border),
            onPressed: () {
              setState(() {
                _isFavorite = !_isFavorite;
              });
            },
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(
                controller: _titleController,
                label: AppLocalizations.of(context)!.title,
                hint: AppLocalizations.of(context)!.enterTitle,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppLocalizations.of(context)!.pleaseEnterTitle;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _categoryController,
                label: AppLocalizations.of(context)!.category,
                hint: AppLocalizations.of(context)!.enterCategory,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _tagsController,
                label: AppLocalizations.of(context)!.tags,
                hint: AppLocalizations.of(context)!.enterTags,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _contentController,
                label: AppLocalizations.of(context)!.promptContent,
                hint: AppLocalizations.of(context)!.enterPromptContent,
                maxLines: 15,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppLocalizations.of(context)!.pleaseEnterContent;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(AppLocalizations.of(context)!.cancel),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6200EA),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    ),
                    onPressed: _savePrompt,
                    child: Text(widget.prompt == null ? AppLocalizations.of(context)!.create : AppLocalizations.of(context)!.update),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFF2D2D2D),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
          validator: validator,
        ),
      ],
    );
  }

  void _savePrompt() async {
    if (_formKey.currentState!.validate()) {
      final tags = _tagsController.text
          .split(',')
          .map((tag) => tag.trim())
          .where((tag) => tag.isNotEmpty)
          .toList();

      final prompt = Prompt(
        id: widget.prompt?.id,
        title: _titleController.text,
        content: _contentController.text,
        category: _categoryController.text.isEmpty ? AppLocalizations.of(context)!.general : _categoryController.text,
        tags: tags,
        isFavorite: _isFavorite,
        createdAt: widget.prompt?.createdAt,
      );

      final provider = context.read<PromptProvider>();
      
      if (widget.prompt == null) {
        await provider.addPrompt(prompt);
      } else {
        await provider.updatePrompt(prompt);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    }
  }
}