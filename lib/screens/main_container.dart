import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import 'islamic_screen.dart';
import 'calendar_screen.dart';
import 'culture_screen.dart';
import 'tools_screen.dart';

class MainContainer extends StatelessWidget {
  const MainContainer({super.key});

  static final List<Widget> _screens = [
    const IslamicScreen(),
    const CalendarScreen(),
    CultureScreen(),
    const ToolsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      body: IndexedStack(
        index: provider.currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: provider.currentIndex,
          onDestinationSelected: (idx) => provider.setIndex(idx),
          indicatorColor: AppTheme.secondary.withValues(alpha: 0.3),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.mosque_rounded),
              label: 'الإسلاميات',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_rounded),
              label: 'الروزنامة',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_rounded),
              label: 'الثقافة',
            ),
            NavigationDestination(
              icon: Icon(Icons.handyman_rounded),
              label: 'أدوات',
            ),
          ],
        ),
      ),
    );
  }
}
