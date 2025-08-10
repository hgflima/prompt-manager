import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../providers/prompt_provider.dart';
import '../models/prompt.dart';
import 'prompt_form_screen.dart';
import '../widgets/prompt_card.dart';
import '../services/import_export_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PromptProvider>().loadPrompts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: Row(
        children: [
          _buildSidebar(),
          Expanded(
            child: Column(
              children: [
                _buildHeader(),
                _buildSearchBar(),
                Expanded(
                  child: _buildPromptsList(),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openPromptForm(context),
        backgroundColor: const Color(0xFF6200EA),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 250,
      color: const Color(0xFF2D2D2D),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Text(
              AppLocalizations.of(context)!.appTitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(color: Colors.grey),
          _buildSidebarItem(
            icon: Icons.home,
            label: AppLocalizations.of(context)!.allPrompts,
            onTap: () {
              context.read<PromptProvider>().setSelectedCategory(null);
              context.read<PromptProvider>().setShowFavoritesOnly(false);
            },
          ),
          _buildSidebarItem(
            icon: Icons.star,
            label: AppLocalizations.of(context)!.favorites,
            onTap: () {
              context.read<PromptProvider>().setShowFavoritesOnly(true);
            },
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              AppLocalizations.of(context)!.categories,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<String>>(
              future: context.read<PromptProvider>().getCategories(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      final category = snapshot.data![index];
                      return _buildSidebarItem(
                        icon: Icons.folder,
                        label: category,
                        onTap: () {
                          context.read<PromptProvider>().setSelectedCategory(category);
                          context.read<PromptProvider>().setShowFavoritesOnly(false);
                        },
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFF2D2D2D),
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          Consumer<PromptProvider>(
            builder: (context, provider, _) {
              final l10n = AppLocalizations.of(context)!;
              String title = l10n.allPrompts;
              if (provider.showFavoritesOnly) {
                title = l10n.favoritePrompts;
              } else if (provider.selectedCategory != null) {
                title = provider.selectedCategory!;
              }
              return Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          const Spacer(),
          PopupMenuButton<String>(
            icon: const Icon(Icons.import_export, color: Colors.white),
            tooltip: AppLocalizations.of(context)!.importExport,
            onSelected: (value) async {
              try {
                switch (value) {
                  case 'import':
                    final count = await ImportExportService.importPrompts();
                    if (mounted) {
                      await context.read<PromptProvider>().loadPrompts();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppLocalizations.of(context)!.importedPrompts(count))),
                      );
                    }
                    break;
                  case 'export':
                    await ImportExportService.exportPrompts();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppLocalizations.of(context)!.promptsExportedSuccessfully)),
                      );
                    }
                    break;
                  case 'export_markdown':
                    await ImportExportService.exportToMarkdown();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppLocalizations.of(context)!.exportedToMarkdown)),
                      );
                    }
                    break;
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.error(e.toString()))),
                  );
                }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'import',
                child: Row(
                  children: [
                    const Icon(Icons.file_upload, size: 20),
                    const SizedBox(width: 8),
                    Text(AppLocalizations.of(context)!.importPrompts),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    const Icon(Icons.file_download, size: 20),
                    const SizedBox(width: 8),
                    Text(AppLocalizations.of(context)!.exportPromptsJson),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'export_markdown',
                child: Row(
                  children: [
                    const Icon(Icons.description, size: 20),
                    const SizedBox(width: 8),
                    Text(AppLocalizations.of(context)!.exportAsMarkdown),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.searchPrompts,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFF2D2D2D),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: (value) {
          context.read<PromptProvider>().setSearchQuery(value);
        },
      ),
    );
  }

  Widget _buildPromptsList() {
    return Consumer<PromptProvider>(
      builder: (context, provider, _) {
        final prompts = provider.prompts;
        
        if (prompts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.note_add, size: 64, color: Colors.grey[600]),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context)!.noPromptsYet,
                  style: TextStyle(color: Colors.grey[600], fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)!.clickToAddFirst,
                  style: TextStyle(color: Colors.grey[700], fontSize: 14),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: prompts.length,
          itemBuilder: (context, index) {
            final prompt = prompts[index];
            return PromptCard(
              prompt: prompt,
              onTap: () => _openPromptForm(context, prompt: prompt),
              onCopy: () => _copyToClipboard(context, prompt),
              onToggleFavorite: () => provider.toggleFavorite(prompt.id),
              onDelete: () => _confirmDelete(context, prompt),
            );
          },
        );
      },
    );
  }

  void _openPromptForm(BuildContext context, {Prompt? prompt}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PromptFormScreen(prompt: prompt),
      ),
    );
  }

  void _copyToClipboard(BuildContext context, Prompt prompt) {
    Clipboard.setData(ClipboardData(text: prompt.content));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.promptCopied),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _confirmDelete(BuildContext context, Prompt prompt) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(AppLocalizations.of(context)!.deletePrompt, style: const TextStyle(color: Colors.white)),
        content: Text(
          AppLocalizations.of(context)!.deletePromptConfirmation(prompt.title),
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () {
              context.read<PromptProvider>().deletePrompt(prompt.id);
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}