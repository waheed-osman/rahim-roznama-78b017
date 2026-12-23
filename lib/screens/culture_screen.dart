import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/hero_crescent_header.dart';
import '../widgets/feature_card.dart';
import 'placeholder_screen.dart';

class CultureScreen extends StatelessWidget {
  const CultureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroCrescentHeader(
              title: 'الثقافة',
              subtitle: 'معرفة ثرية تنير يومك وتثري فكرك',
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('الموسوعة والتراث العربي', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  FeatureCard(
                    title: 'حدث في مثل هذا اليوم',
                    description: 'أهم المناسبات والأحداث التاريخية في هذا اليوم.',
                    icon: Icons.history_edu_rounded,
                    iconColor: AppTheme.secondaryGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'حدث في مثل هذا اليوم',
                      description: 'محطات تاريخية خالدة.',
                      icon: Icons.history_edu_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'موسوعة الشعر العربي',
                    description: 'أجمل القصائد والابيات من العصور المختلفة.',
                    icon: Icons.menu_book_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'موسوعة الشعر',
                      description: 'روائع الشعر الفصيح.',
                      icon: Icons.menu_book_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'الموسوعة الثقافية ومعاني الأسماء',
                    description: 'معلومات عامة ومعاني الأسماء وأصولها.',
                    icon: Icons.lightbulb_rounded,
                    iconColor: AppTheme.accentGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'الموسوعة الثقافية',
                      description: 'ثقافة عامة وموسوعة الأسماء.',
                      icon: Icons.lightbulb_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'الأمثال الشعبية والتراثية',
                    description: 'حكم وأمثال من التراث العربي والعالمي.',
                    icon: Icons.format_quote_rounded,
                    iconColor: AppTheme.secondaryGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'الأمثال الشعبية',
                      description: 'خلاصة تجارب الأجفاك والأجداد.',
                      icon: Icons.format_quote_rounded,
                    ))),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
