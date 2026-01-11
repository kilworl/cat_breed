import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';

class ScrollToTopButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isVisible;

  const ScrollToTopButton({
    super.key,
    required this.onPressed,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      child:
          FloatingActionButton(
                onPressed: onPressed,
                backgroundColor: AppColors.primaryPurple,
                child: const Icon(
                  Icons.arrow_upward,
                  color: AppColors.textPrimary,
                ),
              )
              .animate()
              .shimmer(
                delay: 1000.ms,
                duration: 1500.ms,
                color: AppColors.primaryPink.withOpacity(0.3),
              )
              .then()
              .shake(duration: 300.ms, hz: 2),
    );
  }
}
