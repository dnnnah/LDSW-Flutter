import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/services/favorites_service.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _service = FavoritesService();
  late Future<List<Favorite>> _favorites;

  @override
  void initState() {
    super.initState();
    _favorites = _service.getFavorites();
  }

  void _reload() {
    setState(() {
      _favorites = _service.getFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                0,
              ),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 18,
                    color: AppColors.label,
                  ),
                ),
              ),
            ),

            // ── Título ──
            const Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Favoritos', style: AppTextStyles.largeTitle),
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    'Tus juegos guardados en Firebase',
                    style: AppTextStyles.subheadline,
                  ),
                ],
              ),
            ),

            // ── Lista ──
            Expanded(
              child: FutureBuilder<List<Favorite>>(
                future: _favorites,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 2,
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final favorites = snapshot.data ?? [];

                  if (favorites.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.bookmark_outline_rounded,
                            size: 56,
                            color: AppColors.labelTertiary,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          const Text(
                            'Sin favoritos aún',
                            style: AppTextStyles.title3,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          const Text(
                            'Agrega juegos desde el catálogo',
                            style: AppTextStyles.subheadline,
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async => _reload(),
                    color: AppColors.primary,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        AppSpacing.sm,
                        AppSpacing.md,
                        AppSpacing.xl,
                      ),
                      itemCount: favorites.length,
                      itemBuilder: (context, index) {
                        final fav = favorites[index];
                        return _FavoriteCard(
                          favorite: fav,
                          onDelete: () async {
                            await _service.removeFavorite(fav.docId);
                            _reload();
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  const _FavoriteCard({required this.favorite, required this.onDelete});

  final Favorite favorite;
  final VoidCallback onDelete;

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
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Imagen
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(AppRadius.lg),
            ),
            child: favorite.imageUrl.isNotEmpty
                ? Image.network(
                    favorite.imageUrl,
                    width: 100,
                    height: 80,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 100,
                    height: 80,
                    color: AppColors.separator,
                    child: const Icon(
                      Icons.sports_esports_rounded,
                      color: AppColors.labelTertiary,
                    ),
                  ),
          ),

          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    favorite.name,
                    style: AppTextStyles.headline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.amber,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        favorite.rating.toStringAsFixed(1),
                        style: AppTextStyles.footnote,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Botón eliminar
          GestureDetector(
            onTap: onDelete,
            child: const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Icon(
                Icons.delete_outline_rounded,
                color: AppColors.labelTertiary,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
