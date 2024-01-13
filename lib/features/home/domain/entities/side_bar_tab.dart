import 'package:flutter/material.dart';

@immutable
class SideBarTab {
  const SideBarTab({
    required this.title,
    required this.icon,
    required this.route,
  });
  final String title;
  final IconData icon;
  final String route;
}
