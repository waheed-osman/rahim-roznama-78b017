import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tasbih_model.dart';
import '../models/shopping_item.dart';
import '../models/prayer_tracker.dart';

class AppProvider extends ChangeNotifier {
  int _navIndex = 6; // Default to Roznama screen
  String _cityName = 'الرياض، المملكة العربية السعودية';
  TasbihModel _tasbih = TasbihModel();
  List<ShoppingItem> _shoppingList = [];
  Map<String, PrayerTrackerRecord> _prayerRecords = {};

  int get navIndex => _navIndex;
  String get cityName => _cityName;
  TasbihModel get tasbih => _tasbih;
  List<ShoppingItem> get shoppingList => _shoppingList;

  AppProvider() {
    _loadData();
  }

  void setNavIndex(int index) {
    _navIndex = index;
    notifyListeners();
  }

  void setCityName(String city) {
    _cityName = city;
    notifyListeners();
    _saveData();
  }

  void incrementTasbih() {
    _tasbih.count++;
    if (_tasbih.count > _tasbih.target) {
      _tasbih.count = 1;
    }
    notifyListeners();
    _saveData();
  }

  void resetTasbih() {
    _tasbih.count = 0;
    notifyListeners();
    _saveData();
  }

  void setTasbihPhrase(String phrase, int target) {
    _tasbih.phrase = phrase;
    _tasbih.target = target;
    _tasbih.count = 0;
    notifyListeners();
    _saveData();
  }

  void addShoppingItem(String title) {
    if (title.trim().isEmpty) return;
    final item = ShoppingItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
    );
    _shoppingList.add(item);
    notifyListeners();
    _saveData();
  }

  void toggleShoppingItem(String id) {
    final item = _shoppingList.firstWhere((i) => i.id == id, orElse: () => ShoppingItem(id: '', title: ''));
    if (item.id.isNotEmpty) {
      item.isCompleted = !item.isCompleted;
      notifyListeners();
      _saveData();
    }
  }

  void removeShoppingItem(String id) {
    _shoppingList.removeWhere((i) => i.id == id);
    notifyListeners();
    _saveData();
  }

  PrayerTrackerRecord getTodayPrayerRecord() {
    final todayKey = _getDateKey(DateTime.now());
    if (!_prayerRecords.containsKey(todayKey)) {
      _prayerRecords[todayKey] = PrayerTrackerRecord(dateKey: todayKey);
    }
    return _prayerRecords[todayKey]!;
  }

  void togglePrayer(String prayerKey) {
    final todayKey = _getDateKey(DateTime.now());
    final record = getTodayPrayerRecord();
    if (record.prayers.containsKey(prayerKey)) {
      record.prayers[prayerKey] = !(record.prayers[prayerKey] ?? false);
      notifyListeners();
      _saveData();
    }
  }

  String _getDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // City
    _cityName = prefs.getString('city_name') ?? 'الرياض، المملكة العربية السعودية';

    // Tasbih
    final tasbihStr = prefs.getString('tasbih_data');
    if (tasbihStr != null) {
      try {
        _tasbih = TasbihModel.fromJson(jsonDecode(tasbihStr));
      } catch (_) {}
    }

    // Shopping List
    final shoppingStr = prefs.getString('shopping_list');
    if (shoppingStr != null) {
      try {
        final List decoded = jsonDecode(shoppingStr);
        _shoppingList = decoded.map((e) => ShoppingItem.fromJson(e)).toList();
      } catch (_) {}
    }

    // Prayers
    final prayersStr = prefs.getString('prayer_records');
    if (prayersStr != null) {
      try {
        final Map<String, dynamic> decoded = jsonDecode(prayersStr);
        _prayerRecords = decoded.map((k, v) => MapEntry(k, PrayerTrackerRecord.fromJson(v)));
      } catch (_) {}
    }

    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('city_name', _cityName);
    await prefs.setString('tasbih_data', jsonEncode(_tasbih.toJson()));
    await prefs.setString('shopping_list', jsonEncode(_shoppingList.map((e) => e.toJson()).toList()));
    
    final prayersMap = _prayerRecords.map((k, v) => MapEntry(k, v.toJson()));
    await prefs.setString('prayer_records', jsonEncode(prayersMap));
  }
}
