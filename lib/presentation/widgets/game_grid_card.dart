import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/game_model.dart';
import 'game_image.dart';
import 'rating_badge.dart';

class GameGridCard extends StatelessWidget {
  const GameGridCard({super.key, required this.game});

  final Game game;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: GameImage(url: game.backgroundImage)),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm + 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  game.name,
                  style: AppTextStyles.footnote.copyWith(
                    color: AppColors.label,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                RatingBadge(rating: game.rating),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
