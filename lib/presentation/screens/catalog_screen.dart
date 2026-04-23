import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/game_model.dart';
import '../../data/services/favorites_service.dart';
import '../../data/services/game_service.dart';
import '../widgets/game_list_card.dart';
import '../widgets/game_grid_card.dart';
import 'favorites_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _gameService = GameService();
  final _favService = FavoritesService();

  late Future<List<Game>> _games;
  Set<int> _favoriteIds = {};
  bool _isGrid = false;

  @override
  void initState() {
    super.initState();
    _games = _gameService.fetchGames();
    _loadFavoriteIds();
  }

  Future<void> _loadFavoriteIds() async {
    final favs = await _favService.getFavorites();
    if (mounted) {
      setState(() {
        _favoriteIds = favs.map((f) => f.gameId).toSet();
      });
    }
  }

  Future<void> _toggleFavorite(Game game) async {
    if (_favoriteIds.contains(game.id)) {
      // Buscar el docId y eliminar
      final favs = await _favService.getFavorites();
      final fav = favs.firstWhere((f) => f.gameId == game.id);
      await _favService.removeFavorite(fav.docId);

      if (mounted) {
        setState(() => _favoriteIds.remove(game.id));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${game.name} eliminado de favoritos'),
            backgroundColor: AppColors.labelSecondary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
        );
      }
    } else {
      // Agregar
      await _favService.addFavorite(
        gameId: game.id,
        name: game.name,
        rating: game.rating,
        imageUrl: game.backgroundImage,
      );

      if (mounted) {
        setState(() => _favoriteIds.add(game.id));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${game.name} guardado en favoritos'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildTitleSection(),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _IconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () => Navigator.pop(context),
          ),
          Row(
            children: [
              _IconButton(
                icon: Icons.bookmark_rounded,
                onTap: () async {
                  await Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (_, __, ___) => const FavoritesScreen(),
                      transitionsBuilder: (_, animation, __, child) =>
                          FadeTransition(
                            opacity: CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOut,
                            ),
                            child: child,
                          ),
                      transitionDuration: const Duration(milliseconds: 400),
                    ),
                  );
                  // Recargar favoritos al volver
                  _loadFavoriteIds();
                },
              ),
              const SizedBox(width: AppSpacing.sm),
              _ViewToggle(
                isGrid: _isGrid,
                onToggle: (val) => setState(() => _isGrid = val),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('GameVault', style: AppTextStyles.largeTitle),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Los mejores juegos del momento',
            style: AppTextStyles.subheadline,
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return FutureBuilder<List<Game>>(
      future: _games,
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
          return _ErrorView(error: snapshot.error.toString());
        }

        final games = snapshot.data!;

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOut,
          child: _isGrid ? _buildGrid(games) : _buildList(games),
        );
      },
    );
  }

  Widget _buildList(List<Game> games) {
    return ListView.builder(
      key: const ValueKey('list'),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      itemCount: games.length,
      itemBuilder: (_, i) => GameListCard(
        game: games[i],
        isFavorite: _favoriteIds.contains(games[i].id),
        onFavorite: () => _toggleFavorite(games[i]),
      ),
    );
  }

  Widget _buildGrid(List<Game> games) {
    return GridView.builder(
      key: const ValueKey('grid'),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.7,
      ),
      itemCount: games.length,
      itemBuilder: (_, i) => GameGridCard(
        game: games[i],
        isFavorite: _favoriteIds.contains(games[i].id),
        onFavorite: () => _toggleFavorite(games[i]),
      ),
    );
  }
}

// ── Botón icono ──
class _IconButton extends StatelessWidget {
  const _IconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
        child: Icon(icon, size: 18, color: AppColors.label),
      ),
    );
  }
}

// ── Toggle lista/grid ──
class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.isGrid, required this.onToggle});
  final bool isGrid;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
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
      child: Row(
        children: [
          _ToggleBtn(
            icon: Icons.view_list_rounded,
            isActive: !isGrid,
            onTap: () => onToggle(false),
          ),
          _ToggleBtn(
            icon: Icons.grid_view_rounded,
            isActive: isGrid,
            onTap: () => onToggle(true),
          ),
        ],
      ),
    );
  }
}

class _ToggleBtn extends StatelessWidget {
  const _ToggleBtn({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? AppColors.label : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isActive ? Colors.white : AppColors.labelTertiary,
        ),
      ),
    );
  }
}

// ── Error view ──
class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.error});
  final String error;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 48,
              color: AppColors.labelTertiary,
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Algo salió mal', style: AppTextStyles.title3),
            const SizedBox(height: AppSpacing.xs),
            Text(
              error,
              style: AppTextStyles.subheadline,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
