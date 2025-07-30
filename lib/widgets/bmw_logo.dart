import 'package:flutter/material.dart';
import '../theme/bmw_theme.dart';

class BMWLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final bool showText;
  final bool showIcon;

  const BMWLogo({
    super.key,
    this.width,
    this.height,
    this.showText = true,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: BMWTheme.bmwWhite.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: BMWTheme.bmwBlack.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showText)
            Image.asset(
              'assets/images/bmw_logo.png',
              height: 32,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Text(
                  'BMW',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: BMWTheme.bmwBlue,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

// Gerçek logo dosyası için alternatif widget
class BMWLogoImage extends StatelessWidget {
  final double? width;
  final double? height;

  const BMWLogoImage({
    super.key,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: BMWTheme.bmwWhite.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: BMWTheme.bmwBlack.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(
        'assets/images/bmw_logo.png',
        width: width ?? 120,
        height: height ?? 40,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Logo yüklenemezse fallback olarak text kullan
          return const BMWLogo();
        },
      ),
    );
  }
} 