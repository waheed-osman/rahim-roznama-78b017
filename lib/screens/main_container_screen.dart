import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../core/app_theme.dart';
import 'games_screen.dart';
import 'favorites_screen.dart';
import 'tools_screen.dart';
import 'health_screen.dart';
import 'culture_screen.dart';
import 'islamic_screen.dart';
import 'roznama_screen.dart';

class MainContainerScreen extends StatelessWidget {
  const MainContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final currentIndex = provider.navIndex;

    final List<Widget> screens = const [
      GamesScreen(),
      FavoritesScreen(),
      ToolsScreen(),
      HealthScreen(),
      CultureScreen(),
      IslamicScreen(),
      RoznamaScreen(),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            IndexedStack(
              index: currentIndex,
              children: screens,
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardLight,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryGreen.withValues(alpha: 0.15),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: NavigationBar(
                    selectedIndex: currentIndex,
                    onDestinationSelected: (idx) {
                      provider.setNavIndex(idx);
                    },
                    backgroundColor: AppTheme.cardLight,
                    indicatorColor: AppTheme.primaryGreen.withValues(alpha: 0.2),
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.sports_esports_rounded),
                        label: 'ألعاب',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.star_rounded),
                        label: 'المفضلة',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.construction_rounded),
                        label: 'الأدوات',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.favorite_rounded),
                        label: 'الصحة',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.menu_book_rounded),
                        label: 'الثقافة',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.mosque_rounded),
                        label: 'الإسلاميات',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.calendar_month_rounded),
                        label: 'الروزنامة',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
