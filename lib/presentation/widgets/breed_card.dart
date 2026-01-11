import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/cat_breed.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../providers/favorites_provider.dart';
import 'animated_favorite_button.dart';

class BreedCard extends StatefulWidget {
  final CatBreed breed;
  final VoidCallback onTap;

  const BreedCard({super.key, required this.breed, required this.onTap});

  @override
  State<BreedCard> createState() => _BreedCardState();
}

class _BreedCardState extends State<BreedCard> {
  bool _isPressed = false;
  double _swipeOffset = 0.0;

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, favoritesProvider, child) {
        final isFavorite = favoritesProvider.isFavorite(widget.breed.id);

        return GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) {
            setState(() => _isPressed = false);
            widget.onTap();
          },
          onTapCancel: () => setState(() => _isPressed = false),
          onHorizontalDragUpdate: (details) {
            setState(() {
              _swipeOffset += details.delta.dx * 0.5;
              _swipeOffset = _swipeOffset.clamp(-50.0, 50.0);
            });
          },
          onHorizontalDragEnd: (details) {
            setState(() {
              _swipeOffset = 0.0;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(_swipeOffset * 0.01),
            child: AnimatedScale(
              scale: _isPressed ? 0.95 : 1.0,
              duration: const Duration(milliseconds: 100),
              child: Hero(
                tag: 'breed-${widget.breed.id}',
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      AppConstants.borderRadiusLarge,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isFavorite
                            ? AppColors.primaryPink.withOpacity(0.4)
                            : AppColors.primaryPurple.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppConstants.borderRadiusLarge,
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Image
                        widget.breed.imageUrl != null
                            ? CachedNetworkImage(
                                imageUrl: widget.breed.imageUrl!,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: AppColors.backgroundMedium,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryPurple,
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: AppColors.backgroundMedium,
                                  child: const Icon(
                                    Icons.pets,
                                    size: 48,
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              )
                            : Container(
                                color: AppColors.backgroundMedium,
                                child: const Icon(
                                  Icons.pets,
                                  size: 48,
                                  color: AppColors.textTertiary,
                                ),
                              ),

                        // Gradient Overlay
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),

                        // Favorite Button (Top Right)
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundDark.withOpacity(0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.glassBorder,
                                width: 1,
                              ),
                            ),
                            child: AnimatedFavoriteButton(
                              isFavorite: isFavorite,
                              onToggle: () {
                                favoritesProvider.toggleFavorite(widget.breed);
                              },
                            ),
                          ),
                        ),

                        // Glassmorphic Info Card
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: ClipRRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                padding: const EdgeInsets.all(
                                  AppConstants.paddingMedium,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.glassBackground,
                                  border: Border(
                                    top: BorderSide(
                                      color: AppColors.glassBorder,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      widget.breed.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    if (widget.breed.origin != null)
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.location_on,
                                            size: 14,
                                            color: AppColors.primaryPink,
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              widget.breed.origin!,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodySmall,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
