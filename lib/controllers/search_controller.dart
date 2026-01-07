import 'package:flutter/material.dart';

class SearchController extends ChangeNotifier {
  bool isSearching = false;
  String searchQuery = '';

  void toggleSearch() {
    isSearching = !isSearching;
    if (!isSearching) searchQuery = '';
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    searchQuery = query.toUpperCase();
    notifyListeners();
  }
}
