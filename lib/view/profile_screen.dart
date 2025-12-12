// lib/view/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riqueza_visual/provider/profile_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.isLoading) {
          return Scaffold(
            body: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFFADD8E6),
                    const Color(0xFFFFDAB9),
                    const Color(0xFFE0BBE4),
                  ],
                ),
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),
            ),
          );
        }

        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildBanner(context, viewModel),
                _buildProfileHeader(context, viewModel),
                const SizedBox(height: 40),
                _buildStatsSection(context, viewModel),
                const SizedBox(height: 20),
                _buildBadgesSection(context, viewModel),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBanner(BuildContext context, ProfileViewModel viewModel) {
    return Hero(
      tag: 'banner',
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF667EEA),
              const Color(0xFF764BA2),
              const Color(0xFFF093FB),
              const Color(0xFFF5576C),
            ],
            stops: const [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Patrón decorativo
            Positioned.fill(
              child: CustomPaint(
                painter: CirclePatternPainter(),
              ),
            ),
            // Gradiente inferior
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.4),
                    ],
                  ),
                ),
              ),
            ),
            // Icono decorativo
            Positioned(
              top: 40,
              right: 20,
              child: FadeTransition(
                opacity: AlwaysStoppedAnimation(viewModel.animationValue),
                child: Icon(
                  Icons.videogame_asset,
                  size: 50,
                  color: Colors.white.withOpacity(0.3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, ProfileViewModel viewModel) {
    return Transform.translate(
      offset: const Offset(0, -60),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Marco decorativo animado
              AnimatedContainer(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                width: viewModel.animationValue * 160,
                height: viewModel.animationValue * 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFFFFD700),
                      const Color(0xFFFF6B6B),
                      const Color(0xFF4ECDC4),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),
              // Círculo interno blanco
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
              // Foto de perfil
              GestureDetector(
                onTap: () {
                  viewModel.updateName('UpdatedGamer');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('¡Nombre actualizado!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Hero(
                  tag: 'profile_pic',
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: FadeTransition(
                        opacity: AlwaysStoppedAnimation(viewModel.animationValue),
                        child: Image.network(
                          viewModel.user.profilePicUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          // Nombre del usuario
          FadeTransition(
            opacity: AlwaysStoppedAnimation(viewModel.animationValue),
            child: Text(
              viewModel.user.name,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF667EEA),
                  ),
            ),
          ),
          const SizedBox(height: 5),
          // Nivel con icono
          FadeTransition(
            opacity: AlwaysStoppedAnimation(viewModel.animationValue),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFFFD700).withOpacity(0.3),
                    const Color(0xFFFFA500).withOpacity(0.3),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star,
                    color: Color(0xFFFFD700),
                    size: 18,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Nivel ${viewModel.user.stats['Nivel actual']}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF667EEA),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, ProfileViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.bar_chart,
                color: const Color(0xFF667EEA),
                size: 28,
              ),
              const SizedBox(width: 10),
              Text(
                'Estadísticas',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 24,
                      color: const Color(0xFF667EEA),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemCount: viewModel.user.stats.length,
            itemBuilder: (context, index) {
              String key = viewModel.user.stats.keys.elementAt(index);
              int value = viewModel.user.stats[key]!;
              
              // Colores diferentes para cada tarjeta
              List<Color> gradientColors = [
                [const Color(0xFF667EEA), const Color(0xFF764BA2)],
                [const Color(0xFFF093FB), const Color(0xFFF5576C)],
                [const Color(0xFF4FACFE), const Color(0xFF00F2FE)],
                [const Color(0xFFFFD700), const Color(0xFFFFA500)],
              ][index % 4];

              // Iconos para cada estadística
              IconData icon = [
                Icons.sports_esports,
                Icons.emoji_events,
                Icons.access_time,
                Icons.trending_up,
              ][index % 4];

              return AnimatedContainer(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: gradientColors[0].withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      // Patrón de fondo
                      Positioned(
                        right: -20,
                        bottom: -20,
                        child: Icon(
                          icon,
                          size: 80,
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      // Contenido
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              icon,
                              color: Colors.white,
                              size: 24,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  value.toString(),
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  key,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.white.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBadgesSection(BuildContext context, ProfileViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.workspace_premium,
                color: const Color(0xFF667EEA),
                size: 28,
              ),
              const SizedBox(width: 10),
              Text(
                'Insignias',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 24,
                      color: const Color(0xFF667EEA),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemCount: viewModel.user.badges.length,
            itemBuilder: (context, index) {
              final badge = viewModel.user.badges[index];
              final isSelected = viewModel.selectedBadgeIndex == index;

              return GestureDetector(
                onTap: () {
                  viewModel.selectBadge(index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  transform: Matrix4.identity()
                    ..scale(isSelected ? 1.1 : 1.0),
                  child: FadeTransition(
                    opacity: AlwaysStoppedAnimation(viewModel.animationValue),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? badge.color
                              : Colors.grey.withOpacity(0.3),
                          width: isSelected ? 3 : 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? badge.color.withOpacity(0.4)
                                : Colors.grey.withOpacity(0.2),
                            spreadRadius: isSelected ? 3 : 1,
                            blurRadius: isSelected ? 10 : 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                badge.color,
                                badge.color.withOpacity(0.7),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            child: Icon(
                              badge.icon,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            badge.name,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF667EEA),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Custom Painter para el patrón del banner
class CirclePatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    // Dibujar círculos decorativos
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.3), 40, paint);
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.6), 60, paint);
    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.1), 30, paint);
    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.8), 45, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}