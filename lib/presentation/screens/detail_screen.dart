import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/game_model.dart';
import '../../data/services/favorites_service.dart';
import '../widgets/favorite_button.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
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
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Imagen de cabecera ──
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: AppColors.label,
                ),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(AppSpacing.sm),
                child: FavoriteButton(
                  isFavorite: isFavorite,
                  onTap: onFavorite,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  game.backgroundImage.isNotEmpty
                      ? Image.network(game.backgroundImage, fit: BoxFit.cover)
                      : Container(color: AppColors.separator),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xAAF2F2F7)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Contenido ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título
                  Text(game.name, style: AppTextStyles.title1),

                  const SizedBox(height: AppSpacing.sm),

                  // Géneros
                  if (game.genres.isNotEmpty)
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: game.genres
                          .map((g) => _GenreChip(label: g))
                          .toList(),
                    ),

                  const SizedBox(height: AppSpacing.lg),

                  // Rating
                  _InfoRow(
                    icon: Icons.star_rounded,
                    iconColor: AppColors.amber,
                    label: 'Rating',
                    value: '${game.rating.toStringAsFixed(1)} / 5.0',
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  _InfoRow(
                    icon: Icons.people_rounded,
                    iconColor: AppColors.primary,
                    label: 'Valoraciones',
                    value: '${game.ratingsCount} usuarios',
                  ),

                  const Divider(height: AppSpacing.xl),

                  // Sinopsis
                  Text('Acerca del juego', style: AppTextStyles.title3),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    game.genres.isNotEmpty
                        ? 'Un juego de ${game.genres.join(', ')} '
                              'con una puntuación de ${game.rating.toStringAsFixed(1)} '
                              'basada en ${game.ratingsCount} valoraciones de usuarios.'
                        : 'Sin descripción disponible.',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.labelSecondary,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GenreChip extends StatelessWidget {
  const _GenreChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(icon, color: iconColor, size: 18),
        ),
        const SizedBox(width: AppSpacing.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.caption),
            Text(
              value,
              style: AppTextStyles.footnote.copyWith(
                color: AppColors.label,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
