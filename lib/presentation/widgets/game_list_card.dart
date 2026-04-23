import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/game_model.dart';
import 'game_image.dart';
import 'rating_badge.dart';
import 'favorite_button.dart';

class GameListCard extends StatelessWidget {
  const GameListCard({
    super.key,
    required this.game,
    required this.isFavorite,
    required this.onFavorite,
  });

  final Game game;
  final bool isFavorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GameImage(url: game.backgroundImage, height: 200),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        game.name,
                        style: AppTextStyles.headline,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (game.genres.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          game.genres.take(2).join(' · '),
                          style: AppTextStyles.subheadline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                RatingBadge(rating: game.rating),
                const SizedBox(width: AppSpacing.sm),
                FavoriteButton(isFavorite: isFavorite, onTap: onFavorite),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
