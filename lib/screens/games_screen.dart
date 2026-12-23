import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/hero_crescent_header.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeroCrescentHeader(
              title: 'الألعاب والمسابقات',
              subtitle: 'تحدى ذكائك واختبر معلوماتك الثقافية والدينية',
            ),
            Padding(
              padding: EdgeInsets.all(24.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 40),
                    Icon(Icons.sports_esports_rounded, size: 64, color: AppTheme.primaryGreen),
                    SizedBox(height: 16),
                    Text(
                      'الألعاب الثقافية قادمة قريبباً',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'مسابقات وأسئلة ذكاء لاختبار معلوماتك الإسلامية والتاريخية.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
