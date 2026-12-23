import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/hero_crescent_header.dart';
import '../widgets/feature_card.dart';
import 'placeholder_screen.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroCrescentHeader(
              title: 'الأدوات اليومية',
              subtitle: 'كل ما تحتاجه في مكان واحد لتنظيم حياتك',
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('التنظيم والإنتاجية', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  FeatureCard(
                    title: 'قائمة التسوق والمشتريات',
                    description: 'أضف مشترياتك ورتّب قائمة السوبرماركت بسهولة.',
                    icon: Icons.shopping_cart_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () {
                      _showShoppingBottomSheet(context);
                    },
                  ),
                  FeatureCard(
                    title: 'قراءة الباركود و QR Code',
                    description: 'امسح رموز الاستجابة السريعة والباركود بسرعة.',
                    icon: Icons.qr_code_scanner_rounded,
                    iconColor: AppTheme.secondaryGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'قارئ الباركود',
                      description: 'مسح رموز الاستجابة السريعة والبار كود.',
                      icon: Icons.qr_code_scanner_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'الطقس اليوم والتوقيت العالمي',
                    description: 'حالة الطقس الحالية والوقت في مختلف العواصم.',
                    icon: Icons.wb_sunny_rounded,
                    iconColor: AppTheme.accentGold,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'الطقس والتوقيت',
                      description: 'أحوال الطقس والتوقيت العالمي.',
                      icon: Icons.wb_sunny_rounded,
                    ))),
                  ),
                  FeatureCard(
                    title: 'الحاسبة والأدوات الهندسية',
                    description: 'حاسبة متقدمة، قياس الميلان، وتحويل الوحدات.',
                    icon: Icons.calculate_rounded,
                    iconColor: AppTheme.primaryGreen,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlaceholderScreen(
                      title: 'الحاسبة والأدوات',
                      description: 'أدوات الحساب والتحويل والقياس.',
                      icon: Icons.calculate_rounded,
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

  void _showShoppingBottomSheet(BuildContext context) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
          child: Consumer<AppProvider>(
            builder: (context, provider, child) {
              return SizedBox(
                height: 450,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('قائمة التسوق والمشتريات', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            decoration: const InputDecoration(
                              hintText: 'أضف منتجاً جديداً...',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            provider.addShoppingItem(controller.text);
                            controller.clear();
                          },
                          child: const Text('إضافة'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: provider.shoppingList.isEmpty
                          ? const Center(child: Text('قائمة التسوق فارغة حالياً'))
                          : ListView.builder(
                              itemCount: provider.shoppingList.length,
                              itemBuilder: (context, index) {
                                final item = provider.shoppingList[index];
                                return CheckboxListTile(
                                  title: Text(
                                    item.title,
                                    style: TextStyle(
                                      decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                                      color: item.isCompleted ? AppTheme.textMuted : AppTheme.textDark,
                                    ),
                                  ),
                                  value: item.isCompleted,
                                  onChanged: (_) => provider.toggleShoppingItem(item.id),
                                  secondary: IconButton(
                                    icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                                    onPressed: () => provider.removeShoppingItem(item.id),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
