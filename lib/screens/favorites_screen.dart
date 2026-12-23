import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/hero_crescent_header.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeroCrescentHeader(
              title: 'المفضلة والمحفوظات',
              subtitle: 'كل ما أضفته إلى قائمتك الخاصة للوصول السريع',
            ),
            Padding(
              padding: EdgeInsets.all(24.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 40),
                    Icon(Icons.star_rounded, size: 64, color: AppTheme.secondaryGold),
                    SizedBox(height: 16),
                    Text(
                      'لا توجد عناصر مفضلة بعد',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'اضغط على أيقونة النجمة في أي مقال أو آية لإضافتها هنا.',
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
