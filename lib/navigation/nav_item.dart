import 'package:flutter/material.dart';

/// Navigation link model with section title and key.
class NavItem {
  final String title;
  final int index;
  final GlobalKey key;

  const NavItem({
    required this.title,
    required this.index,
    required this.key,
  });
}
