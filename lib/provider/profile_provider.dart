// lib/provider/profile_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riqueza_visual/models/user_model.dart';

class ProfileViewModel extends ChangeNotifier {
  UserModel _user = UserModel(
    name: 'GamerPro123',
    profilePicUrl: 'https://i0.wp.com/naranjeen.com/wp-content/uploads/2020/03/202003-Profile-Picture-Blue-White-Back.png?resize=768%2C816&ssl=1',
    badges: [
      BadgeModel(
        icon: Icons.emoji_events,
        color: const Color(0xFFFFD700),
        name: 'Campeón',
      ),
      BadgeModel(
        icon: Icons.stars,
        color: const Color(0xFFFF6B6B),
        name: 'Estrella',
      ),
      BadgeModel(
        icon: Icons.shield,
        color: const Color(0xFF4ECDC4),
        name: 'Defensor',
      ),
      BadgeModel(
        icon: Icons.flash_on,
        color: const Color(0xFFFFA500),
        name: 'Rápido',
      ),
      BadgeModel(
        icon: Icons.military_tech,
        color: const Color(0xFF9B59B6),
        name: 'Veterano',
      ),
      BadgeModel(
        icon: Icons.rocket_launch,
        color: const Color(0xFF3498DB),
        name: 'Explorador',
      ),
    ],
    stats: {
      'Juegos terminados': 34,
      'Logros': 321,
      'Horas jugadas': 700,
      'Nivel actual': 45,
    },
  );

  bool _isLoading = true;
  double _animationValue = 0.0;
  int _selectedBadgeIndex = -1;

  UserModel get user => _user;
  bool get isLoading => _isLoading;
  double get animationValue => _animationValue;
  int get selectedBadgeIndex => _selectedBadgeIndex;

  ProfileViewModel() {
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    _animate();
    notifyListeners();
  }

  void _animate() {
    _animationValue = 1.0;
    notifyListeners();
  }

  void selectBadge(int index) {
    _selectedBadgeIndex = index;
    notifyListeners();
  }

  void updateName(String newName) {
    _user = UserModel(
      name: newName,
      profilePicUrl: _user.profilePicUrl,
      badges: _user.badges,
      stats: _user.stats,
    );
    notifyListeners();
  }
}