import 'package:flutter/material.dart';

class BadgeModel {
  final IconData icon;
  final Color color;
  final String name;

  BadgeModel({
    required this.icon,
    required this.color,
    required this.name,
  });
}

class UserModel {
  final String name;
  final String profilePicUrl;
  final List<BadgeModel> badges;
  final Map<String, int> stats;

  UserModel({
    required this.name,
    required this.profilePicUrl,
    required this.badges,
    required this.stats,
  });
}