import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/item_model.dart';

class AppProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isDarkMode = false;
  final List<ItemModel> _favorites = [];

  int get selectedIndex => _selectedIndex;
  bool get isDarkMode => _isDarkMode;
  List<ItemModel> get favorites => _favorites;
  List<ItemModel> get products => dummyProducts;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void changeTab(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleFavorite(ItemModel item) {
    if (_favorites.contains(item)) {
      _favorites.remove(item);
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }

  bool isFavorite(ItemModel item) => _favorites.contains(item);
}