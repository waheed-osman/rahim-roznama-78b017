import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/hero_crescent_header.dart';
import '../widgets/feature_card.dart';
import 'placeholder_screen.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroCrescentHeader(
              title: 'الصحة والعافية',
              subtitle: 'صحتك تبدأ بخطوة وعناية يومية متكاملة',
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('الحاسبات والمتابعة الصحية', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  FeatureCard(
                    title: 'حاسبة كتلة الجسم (BMI)',
                    description: 'اعرف مؤشر كتلة جسمك والوزن المثالي بدقة.',
                    icon: Icons.monitor_weight_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'حاسبة كتلة الجسم',
                      description: 'حساب مؤشر وزن الجسم المثالي.',
                      icon: Icons.monitor_weight_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'حاسبة الحمل والدورة الشهرية',
                    description: 'تابعي مراحل الحمل والدورة الشهرية بكل سهولة.',
                    icon: Icons.pregnant_woman_rounded,
                    iconColor: AppTheme.secondaryGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'حاسبة الحمل والدورة',
                      description: 'متابعة صحية دقيقة للأم.',
                      icon: Icons.pregnant_woman_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'السعرات الحرارية للأغذية',
                    description: 'دليل السعرات الحرارية لكل الأطعمة والوجبات.',
                    icon: Icons.local_dining_rounded,
                    iconColor: AppTheme.accentGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'السعرات الحرارية',
                      description: 'دليل السعرات اليومية.',
                      icon: Icons.local_dining_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'منبه الأدوية والإسعافات الأولية',
                    description: 'تذكير بمواعيد الأدوية ونصائح الإسعافات.',
                    icon: Icons.medication_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'منبه الأدوية',
                      description: 'إدارة مواعيد الأدوية والعقاقير.',
                      icon: Icons.medication_rounded,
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
