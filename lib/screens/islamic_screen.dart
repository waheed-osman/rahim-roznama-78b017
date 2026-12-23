import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/hero_crescent_header.dart';
import '../widgets/feature_card.dart';
import 'placeholder_screen.dart';

class IslamicScreen extends StatelessWidget {
  const IslamicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroCrescentHeader(
              title: 'الإسلاميات',
              subtitle: 'إيمان يرافق يومك وينير قلبك',
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('القرآن الكريم والعلوم', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  FeatureCard(
                    title: 'القرآن الكريم تلاوة وفهم',
                    description: 'تصفح المصحف، آيات وبحث متقدم، وتفسير ميسر.',
                    icon: Icons.menu_book_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                        title: 'القرآن الكريم',
                        description: 'تلاوة آيات الذكر الحكيم والتفسير الموضوعي.',
                        icon: Icons.menu_book_rounded,
                      )));
                    },
                  ),
                  const SizedBox(height: 16),
                  Text('العبادات والأذكار والمسبحة', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  FeatureCard(
                    title: 'المسبحة الإلكترونية',
                    description: 'سبّح واذكر الله مع عداد تفاعلي وتغيير الأذكار بسهولة.',
                    icon: Icons.fingerprint_rounded,
                    iconColor: AppTheme.secondaryGold,
                    onTap: () {
                      _showTasbihBottomSheet(context);
                    },
                  ),
                  FeatureCard(
                    title: 'الأدعية والأذكار اليومية',
                    description: 'حصن المسلم، أذكار الصباح والمساء والأدعية المستجابة.',
                    icon: Icons.auto_stories_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                        title: 'الأدعية والأذكار',
                        description: 'أذكار الصباح والمساء وحصن المسلم كاملة.',
                        icon: Icons.auto_stories_rounded,
                      )));
                    },
                  ),
                  const SizedBox(height: 16),
                  Text('الأدوات الإسلامية', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  FeatureCard(
                    title: 'اتجاه القِبلة والمساجد',
                    description: 'حدد اتجاه القِبلة بدقة وعن طريق بوصلة القبلة.',
                    icon: Icons.explore_rounded,
                    iconColor: AppTheme.accentGold,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                        title: 'اتجاه القِبلة',
                        description: 'تحديد بوصلة القبلة وأقرب المساجد.',
                        icon: Icons.explore_rounded,
                      )));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTasbihBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Consumer<AppProvider>(
          builder: (context, provider, child) {
            final tasbih = provider.tasbih;
            return Container(
              padding: const EdgeInsets.all(24),
              height: 450,
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
                  ),
                  const SizedBox(height: 20),
                  Text(tasbih.phrase, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text('الهدف: ${tasbih.target}', style: Theme.of(context).textTheme.bodyMedium),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => provider.incrementTasbih(),
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppTheme.heroGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryGreen.withValues(alpha: 0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          '${tasbih.count}',
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => provider.resetTasbih(),
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('إعادة ضبط'),
                      ),
                      FilledButton.icon(
                        onPressed: () {
                          provider.setTasbihPhrase('سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', 100);
                        },
                        icon: const Icon(Icons.favorite_rounded),
                        label: const Text('تغيير الذكر'),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
