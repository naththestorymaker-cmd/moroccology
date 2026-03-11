import 'package:flutter/material.dart';
import '../models/saved_item.dart';

class SavedProvider extends ChangeNotifier {

  final List<SavedItem> _savedItems = [];

  List<SavedItem> get savedItems => _savedItems;

  bool isSaved(String id) {
    return _savedItems.any((item) => item.id == id);
  }

  void toggleSaved(SavedItem item) {
    if (isSaved(item.id)) {
      _savedItems.removeWhere((e) => e.id == item.id);
    } else {
      _savedItems.add(item);
    }
    notifyListeners();
  }
}