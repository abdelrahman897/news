import 'package:flutter/material.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/provider/app_provider/app_settings_provider.dart';
import 'package:news/model/artical_data_model.dart';
import 'package:news/model/category_data_model.dart';
import 'package:news/model/source_data_model.dart';
import 'package:news/services/network_handler/network_handler.dart';

class HomeViewModel extends ChangeNotifier {
  int _selectedTapIndex = 0;
  CategoryDataModel? _selectedCategory;
  String _currentLanguage = 'en';

  String get currentLanguage => _currentLanguage;
  List<SourceData> _sourcesList = [];
  List<ArticalDataModel> _articalesList = [];
  int _pageCurrent = 1;
  bool _hasMoreData = true;
  bool _isLoading = false;
  int get selectedTapIndex => _selectedTapIndex;
  int get pageCurrent => _pageCurrent;
  bool get hasMoreData => _hasMoreData;
  bool get isLoading => _isLoading;
  CategoryDataModel? get selectedCategory => _selectedCategory;
  List<SourceData> get sourcesList => _sourcesList;
  List<ArticalDataModel> get articalesList => _articalesList;

  void setSelectedTapIndex(int index, {required String language}) {
    _selectedTapIndex = index;
    _currentLanguage = language;
    getAllArticales(isRefresh: true, language: language);
    notifyListeners();
  }

  Future<void> onCategorySelected(CategoryDataModel category, {required String language}) async {
    _selectedCategory = category;
    _selectedTapIndex = 0;
    _currentLanguage = language;
    notifyListeners();


    await getAllSources(category.id, language: language);
    await getAllArticales(isRefresh: true, language: language);
  }

  void setInitialLanguage(String language) {
    _currentLanguage = language;
  }
  Future<void> getAllSources(String categoryId,{String language = 'en'}) async {
    try {
      _sourcesList = await NetworkHandler.getAllSources(categoryId,language: _currentLanguage);
      notifyListeners();
    } catch (error) {
      throw Exception("Some Thing Wrong");
    }
  }

 Future<void> getAllArticales({bool isRefresh = false, String language = 'en'}) async {
    if (isRefresh) {
      _pageCurrent = 1;
      _hasMoreData = true;
      _articalesList.clear(); 
    }

    if (!_hasMoreData || _isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      
      var newArticles = await NetworkHandler.getAllArticals(
        sourceId: _sourcesList[selectedTapIndex].id,
        page: _pageCurrent, 
        language: language,
      );

      if (newArticles.length < 10) { 
        _hasMoreData = false;
      }

      _articalesList.addAll(newArticles); 
      _pageCurrent++; 
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }  void onTapGoHome() {
    _selectedCategory = null;
    notifyListeners();
  }

  void onThemeChanged(
    String? newValue,
    AppLocalizations l10n,
    AppSettingsProvider settings,
  ) {
    if (newValue == null) return;

    if (newValue == l10n.darkText) {
      settings.changeCurrentThemeMode(ThemeMode.dark);
    } else {
      settings.changeCurrentThemeMode(ThemeMode.light);
    }
  }

  void onLanguageChanged(String? newValue, AppSettingsProvider settings) async{
    if (newValue != null && newValue != _currentLanguage) {
      _currentLanguage = newValue;
      settings.changeCurrentLanguage(newValue);

      if (_selectedCategory != null) {
        await getAllSources(_selectedCategory!.id, language: newValue);
        await getAllArticales(isRefresh: true, language: newValue);
      }
      notifyListeners();
    }
  }

  String getCurrentThemeLabel(
    AppLocalizations l10n,
    AppSettingsProvider settings,
  ) {
    return settings.currentThemeMode == ThemeMode.dark
        ? l10n.darkText
        : l10n.lightText;
  }
}
