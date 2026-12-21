import 'package:flutter/material.dart';
import '../data/athkar_data.dart';
import '../theme/app_theme.dart';
import '../widgets/category_card.dart';
import 'athkar_list_screen.dart';
import 'tasbeeh_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final double fontSize;
  final bool enableHaptics;
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<double> onFontSizeChanged;
  final ValueChanged<bool> onHapticsChanged;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.fontSize,
    required this.enableHaptics,
    required this.onThemeChanged,
    required this.onFontSizeChanged,
    required this.onHapticsChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildCategoriesPage(context),
      TasbeehScreen(enableHaptics: widget.enableHaptics),
      SettingsScreen(
        isDarkMode: widget.isDarkMode,
        fontSize: widget.fontSize,
        enableHaptics: widget.enableHaptics,
        onThemeChanged: widget.onThemeChanged,
        onFontSizeChanged: widget.onFontSizeChanged,
        onHapticsChanged: widget.onHapticsChanged,
      ),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories_rounded),
            label: 'الأذكار',
          ),
          NavigationDestination(
            icon: Icon(Icons.touch_app_outlined),
            selectedIcon: Icon(Icons.touch_app_rounded),
            label: 'السبحة',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesPage(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradientStart = isDark ? const Color(0xFF144237) : AppTheme.primaryEmerald;
    final gradientEnd = isDark ? const Color(0xFF0E2B24) : AppTheme.secondaryEmerald;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'أذكار المسلم',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 18),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [gradientStart, gradientEnd],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '﴿ أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ ﴾',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'سورة الرعد - آية 28',
                      style: TextStyle(
                        color: AppTheme.goldAccent.withValues(alpha: 0.95),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.96,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final category = AthkarData.categories[index];
                  return CategoryCard(
                    category: category,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => AthkarListScreen(
                            category: category,
                            fontSize: widget.fontSize,
                            enableHaptics: widget.enableHaptics,
                          ),
                        ),
                      );
                    },
                  );
                },
                childCount: AthkarData.categories.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
