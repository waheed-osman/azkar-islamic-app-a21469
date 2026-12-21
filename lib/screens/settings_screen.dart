import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final double fontSize;
  final bool enableHaptics;
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<double> onFontSizeChanged;
  final ValueChanged<bool> onHapticsChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.fontSize,
    required this.enableHaptics,
    required this.onThemeChanged,
    required this.onFontSizeChanged,
    required this.onHapticsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الإعدادات',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('الوضع الداكن'),
              subtitle: const Text('مريح للعين أثناء قراءة أذكار المساء والنوم'),
              secondary: Icon(
                isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              ),
              value: isDarkMode,
              onChanged: onThemeChanged,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              title: const Text('الاهتزاز عند التسبيح والعد'),
              subtitle: const Text('نبضة خفيفة عند كل نقرة'),
              secondary: const Icon(Icons.vibration_rounded),
              value: enableHaptics,
              onChanged: onHapticsChanged,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'حجم خط الأذكار',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '${fontSize.round()}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: fontSize,
                    min: 16,
                    max: 30,
                    divisions: 7,
                    onChanged: onFontSizeChanged,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ',
                    style: TextStyle(fontSize: fontSize, height: 1.7),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
