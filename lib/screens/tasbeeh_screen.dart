import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/athkar_data.dart';
import '../theme/app_theme.dart';

class TasbeehScreen extends StatefulWidget {
  final bool enableHaptics;

  const TasbeehScreen({super.key, required this.enableHaptics});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  static const _countKey = 'tasbeeh_count';
  static const _phraseKey = 'tasbeeh_phrase_index';

  int _count = 0;
  int _goal = 33;
  int _selectedPhraseIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _count = prefs.getInt(_countKey) ?? 0;
      _selectedPhraseIndex =
          (prefs.getInt(_phraseKey) ?? 0).clamp(0, AthkarData.tasbeehPhrases.length - 1);
    });
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_countKey, _count);
    await prefs.setInt(_phraseKey, _selectedPhraseIndex);
  }

  void _increment() {
    if (widget.enableHaptics) {
      HapticFeedback.mediumImpact();
    }
    setState(() {
      _count++;
    });
    _saveState();
  }

  void _reset() {
    setState(() {
      _count = 0;
    });
    _saveState();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_count % _goal) / _goal;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF4DB69B) : AppTheme.primaryEmerald;
    final phrase = AthkarData.tasbeehPhrases[_selectedPhraseIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'السبحة الإلكترونية',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'تصفير العداد',
            onPressed: _reset,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: AthkarData.tasbeehPhrases.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final selected = index == _selectedPhraseIndex;
                  return ChoiceChip(
                    label: Text(AthkarData.tasbeehPhrases[index]),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        _selectedPhraseIndex = index;
                      });
                      _saveState();
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 33, label: Text('33')),
                ButtonSegment(value: 100, label: Text('100')),
                ButtonSegment(value: 1000, label: Text('1000')),
              ],
              selected: {_goal},
              onSelectionChanged: (selection) {
                setState(() {
                  _goal = selection.first;
                });
              },
            ),
            const Spacer(),
            Text(
              phrase,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: _increment,
              child: SizedBox(
                width: 240,
                height: 240,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      height: 240,
                      child: CircularProgressIndicator(
                        value: progress == 0 && _count > 0 ? 1.0 : progress,
                        strokeWidth: 12,
                        backgroundColor: primaryColor.withValues(alpha: 0.14),
                        valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Container(
                      width: 196,
                      height: 196,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: primaryColor,
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withValues(alpha: 0.28),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$_count',
                            style: const TextStyle(
                              fontSize: 52,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'اضغط للتسبيح',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Text(
              'الدورات المكتملة: ${_count ~/ _goal} (الهدف الحالي: $_goal)',
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.70),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
