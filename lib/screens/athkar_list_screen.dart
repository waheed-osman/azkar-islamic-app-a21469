import 'package:flutter/material.dart';
import '../models/thikr_model.dart';
import '../widgets/thikr_card.dart';

class AthkarListScreen extends StatefulWidget {
  final ThikrCategory category;
  final double fontSize;
  final bool enableHaptics;

  const AthkarListScreen({
    super.key,
    required this.category,
    required this.fontSize,
    required this.enableHaptics,
  });

  @override
  State<AthkarListScreen> createState() => _AthkarListScreenState();
}

class _AthkarListScreenState extends State<AthkarListScreen> {
  late List<int> _counts;

  @override
  void initState() {
    super.initState();
    _counts = List<int>.filled(widget.category.items.length, 0);
  }

  void _increment(int index) {
    final target = widget.category.items[index].targetCount;
    if (_counts[index] < target) {
      setState(() {
        _counts[index]++;
      });
    }
  }

  void _resetItem(int index) {
    setState(() {
      _counts[index] = 0;
    });
  }

  void _resetAll() {
    setState(() {
      _counts = List<int>.filled(widget.category.items.length, 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = List.generate(
      widget.category.items.length,
      (i) => _counts[i] >= widget.category.items[i].targetCount ? 1 : 0,
    ).fold<int>(0, (sum, value) => sum + value);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'إعادة ضبط الكل',
            onPressed: _resetAll,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: widget.category.items.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'اضغط على البطاقة للعد التنازلي',
                      style: TextStyle(fontSize: 13),
                    ),
                    Text(
                      'المكتمل: $completedCount / ${widget.category.items.length}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final itemIndex = index - 1;
          return ThikrCard(
            item: widget.category.items[itemIndex],
            currentCount: _counts[itemIndex],
            fontSize: widget.fontSize,
            enableHaptics: widget.enableHaptics,
            onTapCount: () => _increment(itemIndex),
            onReset: () => _resetItem(itemIndex),
          );
        },
      ),
    );
  }
}
