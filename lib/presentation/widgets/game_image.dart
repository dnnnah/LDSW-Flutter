import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class GameImage extends StatelessWidget {
  const GameImage({required this.url, this.height});

  final String url;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: url.isNotEmpty
          ? Image.network(
              url,
              height: height,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (_, child, progress) {
                if (progress == null) return child;
                return Skeleton(height: height ?? 140);
              },
              errorBuilder: (_, __, ___) => Placeholder(height: height ?? 140),
            )
          : Placeholder(height: height ?? 140),
    );
  }
}

class Skeleton extends StatefulWidget {
  const Skeleton({required this.height});
  final double height;

  @override
  State<Skeleton> createState() => SkeletonState();
}

class SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 0.4,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        height: widget.height,
        width: double.infinity,
        color: AppColors.separator,
      ),
    );
  }
}

class Placeholder extends StatelessWidget {
  const Placeholder({required this.height});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      color: AppColors.separator,
      child: const Icon(
        Icons.sports_esports_rounded,
        size: 40,
        color: AppColors.labelTertiary,
      ),
    );
  }
}
