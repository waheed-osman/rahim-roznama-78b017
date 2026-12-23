import 'package:flutter_test/flutter_test.dart';
import 'package:rahim_roznama/models/tasbih_model.dart';
import 'package:rahim_roznama/models/shopping_item.dart';
import 'package:rahim_roznama/models/prayer_tracker.dart';

void main() {
  group('TasbihModel Tests', () {
    test('Initial values are correct', () {
      final tasbih = TasbihModel();
      expect(tasbih.count, 0);
      expect(tasbih.target, 33);
      expect(tasbih.phrase, 'سُبْحَانَ اللَّهِ');
    });

    test('Serialization and deserialization work', () {
      final tasbih = TasbihModel(count: 5, target: 99, phrase: 'الله أكبر');
      final json = tasbih.toJson();
      final decoded = TasbihModel.fromJson(json);

      expect(decoded.count, 5);
      expect(decoded.target, 99);
      expect(decoded.phrase, 'الله أكبر');
    });
  });

  group('ShoppingItem Tests', () {
    test('Toggle state correctly', () {
      final item = ShoppingItem(id: '1', title: 'تمر', isCompleted: false);
      expect(item.isCompleted, false);
      item.isCompleted = !item.isCompleted;
      expect(item.isCompleted, true);
    });
  });

  group('PrayerTrackerRecord Tests', () {
    test('Default prayers are initialized', () {
      final record = PrayerTrackerRecord(dateKey: '2026-12-22');
      expect(record.prayers['Fajr'], false);
      expect(record.prayers['Dhuhr'], false);
    });
  });
}
