class PrayerTrackerRecord {
  final String dateKey; // YYYY-MM-DD
  Map<String, bool> prayers; // fajr, dhuhr, asr, maghrib, isha

  PrayerTrackerRecord({
    required this.dateKey,
    Map<String, bool>? prayers,
  }) : prayers = prayers ?? {
          'Fajr': false,
          'Dhuhr': false,
          'Asr': false,
          'Maghrib': false,
          'Isha': false,
        };

  Map<String, dynamic> toJson() => {
        'dateKey': dateKey,
        'prayers': prayers,
      };

  factory PrayerTrackerRecord.fromJson(Map<String, dynamic> json) => PrayerTrackerRecord(
        dateKey: json['dateKey'] ?? '',
        prayers: Map<String, bool>.from(json['prayers'] ?? {}),
      );
}
