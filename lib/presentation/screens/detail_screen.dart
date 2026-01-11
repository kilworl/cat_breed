import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../domain/entities/cat_breed.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/stat_bar.dart';

class DetailScreen extends StatefulWidget {
  final CatBreed breed;

  const DetailScreen({super.key, required this.breed});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final imageHeight = screenHeight * 0.35;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.primaryGradient,
          ),
        ),
        child: Column(
          children: [
            // Fixed Image Header (always visible)
            SizedBox(
              height: imageHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'breed-${widget.breed.id}',
                    child: widget.breed.imageUrl != null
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
                          )
                        : Container(
                            color: AppColors.backgroundMedium,
                            child: const Icon(
                              Icons.pets,
                              size: 80,
                              color: AppColors.textTertiary,
                            ),
                          ),
                  ),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.backgroundDark.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                  // Back Button
                  Positioned(
                        top: MediaQuery.of(context).padding.top + 16,
                        left: 16,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppConstants.borderRadiusMedium,
                          ),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.glassBackground,
                                borderRadius: BorderRadius.circular(
                                  AppConstants.borderRadiusMedium,
                                ),
                                border: Border.all(
                                  color: AppColors.glassBorder,
                                  width: 1,
                                ),
                              ),
                              child: IconButton(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.arrow_back),
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms)
                      .scale(
                        begin: const Offset(0.8, 0.8),
                        duration: 600.ms,
                        curve: Curves.easeOut,
                      ),
                ],
              ),
            ),

            // Scrollable Content (only this part scrolls)
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.backgroundDark,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppConstants.borderRadiusXLarge),
                    topRight: Radius.circular(AppConstants.borderRadiusXLarge),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Breed Name
                      Text(
                            widget.breed.name,
                            style: Theme.of(context).textTheme.displaySmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          )
                          .animate()
                          .fadeIn(duration: 600.ms)
                          .slideX(
                            begin: -0.2,
                            end: 0.0,
                            duration: 600.ms,
                            curve: Curves.easeOut,
                          ),

                      const SizedBox(height: 16),

                      // Origin
                      if (widget.breed.origin != null)
                        _buildInfoChip(
                          icon: Icons.location_on,
                          label: widget.breed.origin!,
                        ),

                      const SizedBox(height: 24),

                      // Stats Section
                      _buildGlassCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Characteristics',
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 20),
                                if (widget.breed.intelligence != null)
                                  StatBar(
                                    label: 'Intelligence',
                                    value: widget.breed.intelligence!,
                                  ),
                                const SizedBox(height: 16),
                                if (widget.breed.adaptability != null)
                                  StatBar(
                                    label: 'Adaptability',
                                    value: widget.breed.adaptability!,
                                  ),
                                const SizedBox(height: 16),
                                if (widget.breed.lifeSpan != null)
                                  _buildInfoRow(
                                    'Life Span',
                                    '${widget.breed.lifeSpan} years',
                                  ),
                              ],
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 600.ms)
                          .slideY(
                            begin: 0.2,
                            end: 0.0,
                            delay: 200.ms,
                            duration: 600.ms,
                            curve: Curves.easeOut,
                          ),

                      const SizedBox(height: 24),

                      // Temperament
                      if (widget.breed.temperament != null)
                        _buildGlassCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Temperament',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 12),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: widget.breed.temperament!
                                        .split(',')
                                        .map(
                                          (trait) =>
                                              _buildTraitChip(trait.trim()),
                                        )
                                        .toList(),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 400.ms, duration: 600.ms)
                            .slideY(
                              begin: 0.2,
                              end: 0.0,
                              delay: 400.ms,
                              duration: 600.ms,
                              curve: Curves.easeOut,
                            ),

                      const SizedBox(height: 24),

                      // Description
                      if (widget.breed.description != null)
                        _buildGlassCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'About',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    widget.breed.description!,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 600.ms, duration: 600.ms)
                            .slideY(
                              begin: 0.2,
                              end: 0.0,
                              delay: 600.ms,
                              duration: 600.ms,
                              curve: Curves.easeOut,
                            ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          decoration: BoxDecoration(
            color: AppColors.glassBackground,
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
            border: Border.all(color: AppColors.glassBorder, width: 1),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildInfoChip({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: AppColors.cardGradient),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.textPrimary),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildTraitChip(String trait) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        border: Border.all(
          color: AppColors.primaryPurple.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(trait, style: Theme.of(context).textTheme.bodySmall),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryPink,
          ),
        ),
      ],
    );
  }
}
