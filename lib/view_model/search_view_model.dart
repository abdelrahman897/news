import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news/model/artical_data_model.dart';
import 'package:news/services/network_handler/network_handler.dart';

class SearchViewModel extends ChangeNotifier {
  Timer? _debounceTimer;
  int _pageCurrent = 1;
  bool _hasMoreData = true;
  bool _isLoading = false;
  int get currentPage => _pageCurrent;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;
  List<ArticalDataModel> _articalFilttering = [];
  List<ArticalDataModel> get articalFilttering => _articalFilttering;

  void clearSearch() {
    _articalFilttering = [];
    _pageCurrent = 1;
    _hasMoreData = true;
    _isLoading = false;
    _debounceTimer?.cancel();
    notifyListeners();
  }

  void onSearchTextChanged(String searchText,{String language = 'en'}) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

   if (searchText.trim().isEmpty) {
      clearSearch();
      return;
    }
    _debounceTimer = Timer(const Duration(milliseconds: 800), () async {
      await onSearchArticales(searchText: searchText, isRefresh: true,language: language);
    });
  }

  Future<void> onSearchArticales({
    required String searchText,
    bool isRefresh = false,
    String language = 'en',
  }) async {

    if (searchText.isEmpty) return;

    if (isRefresh) {
      _pageCurrent = 1;
      _hasMoreData = true;
      _articalFilttering.clear();
    }

    if (!_hasMoreData || _isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      var articals = await NetworkHandler.searchOfArticals(
        textSearch: searchText,
        page: _pageCurrent,
        language: language,
      );

      if (articals.length < 10) {
        _hasMoreData = false;
      }

      _articalFilttering.addAll(articals);
      _pageCurrent++;

      notifyListeners();
    } catch (error) {
      debugPrint("Search Error: $error");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
