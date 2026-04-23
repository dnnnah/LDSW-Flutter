import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    required this.isFavorite,
    required this.onTap,
    this.small = false,
  });

  final bool isFavorite;
  final VoidCallback onTap;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.all(small ? AppSpacing.xs + 2 : AppSpacing.sm),
        decoration: BoxDecoration(
          color: isFavorite
              ? AppColors.primaryLight
              : Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(AppRadius.sm),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          isFavorite ? Icons.bookmark_rounded : Icons.bookmark_add_rounded,
          color: isFavorite ? AppColors.primary : AppColors.labelTertiary,
          size: small ? 16 : 20,
        ),
      ),
    );
  }
}
