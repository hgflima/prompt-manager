import 'package:flutter/foundation.dart';
import '../models/prompt.dart';
import '../database/database_helper.dart';

class PromptProvider extends ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;
  
  List<Prompt> _prompts = [];
  List<Prompt> _filteredPrompts = [];
  String _searchQuery = '';
  String? _selectedCategory;
  bool _showFavoritesOnly = false;

  List<Prompt> get prompts => _filteredPrompts.isEmpty && _searchQuery.isEmpty && _selectedCategory == null && !_showFavoritesOnly
      ? _prompts
      : _filteredPrompts;
  
  String get searchQuery => _searchQuery;
  String? get selectedCategory => _selectedCategory;
  bool get showFavoritesOnly => _showFavoritesOnly;

  Future<void> loadPrompts() async {
    _prompts = await _databaseHelper.getAllPrompts();
    _applyFilters();
    notifyListeners();
  }

  Future<void> addPrompt(Prompt prompt) async {
    await _databaseHelper.createPrompt(prompt);
    await loadPrompts();
  }

  Future<void> updatePrompt(Prompt prompt) async {
    await _databaseHelper.updatePrompt(prompt);
    await loadPrompts();
  }

  Future<void> deletePrompt(String id) async {
    await _databaseHelper.deletePrompt(id);
    await loadPrompts();
  }

  Future<void> toggleFavorite(String id) async {
    final prompt = _prompts.firstWhere((p) => p.id == id);
    final updatedPrompt = prompt.copyWith(isFavorite: !prompt.isFavorite);
    await updatePrompt(updatedPrompt);
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void setSelectedCategory(String? category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setShowFavoritesOnly(bool value) {
    _showFavoritesOnly = value;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredPrompts = _prompts;

    if (_showFavoritesOnly) {
      _filteredPrompts = _filteredPrompts.where((p) => p.isFavorite).toList();
    }

    if (_selectedCategory != null && _selectedCategory!.isNotEmpty) {
      _filteredPrompts = _filteredPrompts.where((p) => p.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      _filteredPrompts = _filteredPrompts.where((p) =>
          p.title.toLowerCase().contains(query) ||
          p.content.toLowerCase().contains(query) ||
          p.tags.any((tag) => tag.toLowerCase().contains(query))
      ).toList();
    }
  }

  Future<List<String>> getCategories() async {
    return await _databaseHelper.getCategories();
  }

  Prompt? getPromptById(String id) {
    try {
      return _prompts.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}