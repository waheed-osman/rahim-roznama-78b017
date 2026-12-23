import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart' as intl;
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/hero_crescent_header.dart';

class RoznamaScreen extends StatelessWidget {
  const RoznamaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final now = DateTime.now();
    final formatter = intl.DateFormat('EEEE, d MMMM yyyy', 'ar');
    final formattedDate = formatter.format(now);
    
    HijriCalendar.setLocal('ar');
    final hijriDate = HijriCalendar.now();
    final hijriFormatted = '${hijriDate.hDay} ${hijriDate.longMonthName} ${hijriDate.hYear} هـ';

    final prayerRecord = provider.getTodayPrayerRecord();

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeroCrescentHeader(
              title: 'مرحباً بك، رفيق الروزنامة',
              subtitle: provider.cityName,
              bottomChild: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formattedDate,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hijriFormatted,
                          style: const TextStyle(color: AppTheme.accentGold, fontSize: 14),
                        ),
                      ],
                    ),
                    const Icon(Icons.calendar_month_rounded, color: AppTheme.accentGold, size: 36),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('مواقيت الصلاة اليوم', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.3,
                    children: [
                      _buildPrayerCard('الفجر', '04:35 ص', Icons.wb_twilight_rounded),
                      _buildPrayerCard('الشروق', '06:02 ص', Icons.wb_sunny_rounded),
                      _buildPrayerCard('الظهر', '11:58 ص', Icons.light_mode_rounded),
                      _buildPrayerCard('العصر', '03:15 م', Icons.wb_sunny_outlined),
                      _buildPrayerCard('المغرب', '05:54 م', Icons.nights_stay_rounded),
                      _buildPrayerCard('العشاء', '07:11 م', Icons.nightlight_round_rounded),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text('مسجل العبادات اليومي', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: prayerRecord.prayers.entries.map((entry) {
                          final prayerAr = _translatePrayer(entry.key);
                          return CheckboxListTile(
                            title: Text(prayerAr, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: const Text('أديت في الوقت والجماعة'),
                            value: entry.value,
                            activeColor: AppTheme.primaryGreen,
                            onChanged: (_) {
                              provider.togglePrayer(entry.key);
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _translatePrayer(String key) {
    switch (key) {
      case 'Fajr': return 'صلاة الفجر';
      case 'Dhuhr': return 'صلاة الظهر';
      case 'Asr': return 'صلاة العصر';
      case 'Maghrib': return 'صلاة المغرب';
      case 'Isha': return 'صلاة العشاء';
      default: return key;
    }
  }

  Widget _buildPrayerCard(String name, String time, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreen.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppTheme.primaryGreen, size: 22),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 2),
          Text(time, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        ],
      ),
    );
  }
}
