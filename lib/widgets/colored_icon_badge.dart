import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Círculo colorido com ícone (equivalente aos circulo_*.xml do Android).
class ColoredIconBadge extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final double size;
  final Color iconColor;

  const ColoredIconBadge({
    super.key,
    required this.icon,
    this.backgroundColor = AppColors.iconeAzul,
    this.size = 44,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(icon, color: iconColor, size: size * 0.55),
    );
  }
}

/// Círculo branco com sombra e o logo do app dentro.
/// Se `assets/images/app_icone.png` ainda não existir, mostra um ícone no lugar.
class LogoCircle extends StatelessWidget {
  final double size;
  final String assetPath;
  final double innerPadding;

  const LogoCircle({
    super.key,
    this.size = 150,
    this.assetPath = 'assets/images/app_icone.png',
    this.innerPadding = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(innerPadding),
      decoration: const BoxDecoration(
        color: AppColors.textoClaro,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Icon(
          Icons.health_and_safety_rounded,
          size: size * 0.5,
          color: AppColors.azulPrincipal,
        ),
      ),
    );
  }
}
