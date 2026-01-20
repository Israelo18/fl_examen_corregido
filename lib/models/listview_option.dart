import 'package:flutter/material.dart';

class ListViewOption {
  final String route;
  final IconData icon;
  final IconData trailing;
  final String name;
  final Widget screen;

  ListViewOption({
    required this.route,
    required this.icon,
    required this.trailing,
    required this.name,
    required this.screen,
  });
}