import 'package:flutter/material.dart';

class ThikrItem {
  final String text;
  final String reference;
  final String benefit;
  final int targetCount;

  const ThikrItem({
    required this.text,
    required this.reference,
    this.benefit = '',
    this.targetCount = 1,
  });
}

class ThikrCategory {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<ThikrItem> items;

  const ThikrCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.items,
  });
}
