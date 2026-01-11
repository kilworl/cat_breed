import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../providers/cat_breeds_provider.dart';
import '../widgets/breed_card.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/animated_search_bar.dart';
import '../widgets/floating_particles.dart';
import '../widgets/scroll_to_top_button.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  final ScrollController _scrollController = ScrollController();
  bool _showScrollToTop = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CatBreedsProvider>().fetchBreeds();
    });

    // Listen to scroll position
    _scrollController.addListener(() {
      if (_scrollController.offset > 400 && !_showScrollToTop) {
        setState(() => _showScrollToTop = true);
      } else if (_scrollController.offset <= 400 && _showScrollToTop) {
        setState(() => _showScrollToTop = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: AppColors.primaryGradient,
              ),
            ),
          ),

          // Floating Particles
          const Positioned.fill(child: FloatingParticles()),

          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Custom App Bar with Glassmorphism
                _buildAppBar(context),

                // Search Bar
                Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingMedium,
                        vertical: AppConstants.paddingSmall,
                      ),
                      child: AnimatedSearchBar(
                        onSearch: (query) {
                          setState(() {
                            _searchQuery = query.toLowerCase();
                          });
                        },
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 400.ms, duration: 600.ms)
                    .slideY(
                      begin: -0.2,
                      end: 0.0,
                      delay: 400.ms,
                      duration: 600.ms,
                      curve: Curves.easeOut,
                    ),

                // Content
                Expanded(
                  child: Consumer<CatBreedsProvider>(
                    builder: (context, provider, child) {
                      if (provider.isLoading) {
                        return const ShimmerLoading();
                      }

                      if (provider.hasError) {
                        return _buildErrorState(provider);
                      }

                      if (provider.hasData) {
                        // Filter breeds based on search query
                        final filteredBreeds = _searchQuery.isEmpty
                            ? provider.breeds
                            : provider.breeds
                                  .where(
                                    (breed) =>
                                        breed.name.toLowerCase().contains(
                                          _searchQuery,
                                        ) ||
                                        (breed.origin?.toLowerCase().contains(
                                              _searchQuery,
                                            ) ??
                                            false),
                                  )
                                  .toList();

                        if (filteredBreeds.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.search_off,
                                  size: 80,
                                  color: AppColors.textTertiary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No breeds found',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Try a different search term',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          );
                        }

                        return RefreshIndicator(
                          onRefresh: provider.fetchBreeds,
                          color: AppColors.primaryPink,
                          backgroundColor: AppColors.backgroundMedium,
                          child: GridView.builder(
                            controller:
                                _scrollController, // Added scroll controller
                            padding: const EdgeInsets.all(
                              AppConstants.paddingMedium,
                            ),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount:
                                      AppConstants.gridCrossAxisCount,
                                  crossAxisSpacing:
                                      AppConstants.gridCrossAxisSpacing,
                                  mainAxisSpacing:
                                      AppConstants.gridMainAxisSpacing,
                                  childAspectRatio:
                                      AppConstants.gridChildAspectRatio,
                                ),
                            itemCount: filteredBreeds.length,
                            itemBuilder: (context, index) {
                              final breed = filteredBreeds[index];
                              return BreedCard(
                                    breed: breed,
                                    onTap: () {
                                      Navigator.of(context).push(
                                        PageRouteBuilder(
                                          pageBuilder:
                                              (
                                                context,
                                                animation,
                                                secondaryAnimation,
                                              ) => DetailScreen(breed: breed),
                                          transitionsBuilder:
                                              (
                                                context,
                                                animation,
                                                secondaryAnimation,
                                                child,
                                              ) {
                                                return FadeTransition(
                                                  opacity: animation,
                                                  child: child,
                                                );
                                              },
                                          transitionDuration: AppConstants
                                              .pageTransitionDuration,
                                        ),
                                      );
                                    },
                                  )
                                  .animate()
                                  .fadeIn(
                                    delay: (index * 50).ms,
                                    duration: 400.ms,
                                  )
                                  .slideY(
                                    begin: 0.2,
                                    end: 0.0,
                                    delay: (index * 50).ms,
                                    duration: 400.ms,
                                    curve: Curves.easeOut,
                                  )
                                  .scale(
                                    begin: const Offset(0.8, 0.8),
                                    delay: (index * 50).ms,
                                    duration: 400.ms,
                                    curve: Curves.easeOut,
                                  );
                            },
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: ScrollToTopButton(
        isVisible: _showScrollToTop,
        onPressed: () {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
          );
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge,
                  vertical: AppConstants.paddingMedium,
                ),
                decoration: BoxDecoration(
                  color: AppColors.glassBackground,
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadiusLarge,
                  ),
                  border: Border.all(color: AppColors.glassBorder, width: 1),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: AppColors.cardGradient,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppConstants.borderRadiusMedium,
                        ),
                      ),
                      child: const Icon(
                        Icons.pets,
                        color: AppColors.textPrimary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cat Breeds',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            'Explore & Learn',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 600.ms)
        .slideY(begin: -0.3, end: 0.0, duration: 600.ms, curve: Curves.easeOut);
  }

  Widget _buildErrorState(CatBreedsProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 80, color: AppColors.error),
            const SizedBox(height: 24),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              provider.errorMessage,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: provider.retry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                foregroundColor: AppColors.textPrimary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadiusMedium,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
