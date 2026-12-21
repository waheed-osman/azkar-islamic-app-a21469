import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/thikr_model.dart';
import '../theme/app_theme.dart';

class ThikrCard extends StatelessWidget {
  final ThikrItem item;
  final int currentCount;
  final double fontSize;
  final bool enableHaptics;
  final VoidCallback onTapCount;
  final VoidCallback onReset;

  const ThikrCard({
    super.key,
    required this.item,
    required this.currentCount,
    required this.fontSize,
    required this.enableHaptics,
    required this.onTapCount,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = (item.targetCount - currentCount).clamp(0, item.targetCount);
    final isCompleted = remaining == 0;
    final progress = item.targetCount == 0 ? 1.0 : (currentCount / item.targetCount).clamp(0.0, 1.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF4DB69B) : AppTheme.primaryEmerald;

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isCompleted
            ? null
            : () {
                if (enableHaptics) {
                  HapticFeedback.lightImpact();
                }
                onTapCount();
              },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.text,
                    style: TextStyle(
                      fontSize: fontSize,
                      height: 1.85,
                      fontWeight: FontWeight.w500,
                      color: isCompleted
                          ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.50)
                          : Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  if (item.benefit.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.goldAccent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            size: 16,
                            color: isDark ? AppTheme.goldAccent : const Color(0xFF8C6D00),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item.benefit,
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark ? AppTheme.goldAccent : const Color(0xFF6B5300),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.reference,
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.60),
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'نسخ الذكر',
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: item.text));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('تم نسخ الذكر إلى الحافظة'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy_rounded, size: 20),
                      ),
                      if (currentCount > 0)
                        IconButton(
                          tooltip: 'إعادة العداد',
                          onPressed: onReset,
                          icon: const Icon(Icons.refresh_rounded, size: 20),
                        ),
                      const SizedBox(width: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isCompleted ? Colors.green.shade600 : primaryColor,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isCompleted) ...[
                              const Icon(Icons.check_rounded, color: Colors.white, size: 18),
                              const SizedBox(width: 4),
                              const Text(
                                'تم',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ] else
                              Text(
                                '$remaining / ${item.targetCount}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: primaryColor.withValues(alpha: 0.10),
              valueColor: AlwaysStoppedAnimation<Color>(
                isCompleted ? Colors.green.shade600 : primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
