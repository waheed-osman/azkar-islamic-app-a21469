import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AzkarApp());
}

class AzkarApp extends StatefulWidget {
  const AzkarApp({super.key});

  @override
  State<AzkarApp> createState() => _AzkarAppState();
}

class _AzkarAppState extends State<AzkarApp> {
  static const _darkKey = 'dark_mode';
  static const _fontKey = 'font_size';
  static const _hapticsKey = 'enable_haptics';

  bool _isDarkMode = false;
  double _fontSize = 20.0;
  bool _enableHaptics = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _isDarkMode = prefs.getBool(_darkKey) ?? false;
      _fontSize = prefs.getDouble(_fontKey) ?? 20.0;
      _enableHaptics = prefs.getBool(_hapticsKey) ?? true;
    });
  }

  Future<void> _setDarkMode(bool value) async {
    setState(() => _isDarkMode = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkKey, value);
  }

  Future<void> _setFontSize(double value) async {
    setState(() => _fontSize = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_fontKey, value);
  }

  Future<void> _setHaptics(bool value) async {
    setState(() => _enableHaptics = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hapticsKey, value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'أذكار المسلم',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: HomeScreen(
        isDarkMode: _isDarkMode,
        fontSize: _fontSize,
        enableHaptics: _enableHaptics,
        onThemeChanged: _setDarkMode,
        onFontSizeChanged: _setFontSize,
        onHapticsChanged: _setHaptics,
      ),
    );
  }
}
