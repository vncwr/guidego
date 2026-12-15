import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  Widget build(BuildContext context) {
    final featured = [
      cantilanDestinations.firstWhere((d) => d.id == 'ayoke-island'),
      cantilanDestinations.firstWhere((d) => d.id == 'baluarte-beach'),
      cantilanDestinations.firstWhere((d) => d.id == 'cantilan-river'),
    ];

    return GuideScreenShell(
      current: AppScreen.home,
      onNavigate: controller.go,
      showBottomNav: true,
      backgroundGradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: [0.0, 0.28],
        colors: [AppColors.teal50, AppColors.white],
      ),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your local travel companion',
                        style: AppText.body(13, color: AppColors.muted),
                      ),
                      const SizedBox(height: 2),
                      Text('Explore Cantilan', style: AppText.heading(25)),
                      const SizedBox(height: 5),
                      GestureDetector(
                        onTap: () => controller.go(AppScreen.map),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: AppColors.teal800,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                controller.userLocation,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.body(
                                  11.5,
                                  color: AppColors.teal800,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 2),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 16,
                              color: AppColors.teal800,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'You have 3 Cantilan travel updates and booking reminders.',
                            ),
                          ),
                        );
                      },
                      child: Stack(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(color: AppColors.line),
                            ),
                            child: const Icon(
                              Icons.notifications_none_rounded,
                              size: 20,
                              color: AppColors.teal800,
                            ),
                          ),
                          Positioned(
                            right: 8,
                            top: 7,
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: AppColors.coral,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => controller.go(AppScreen.profile),
                      child: GuideAvatar(
                        initials: controller.userInitials,
                        palette: AvatarPalette.coral,
                        size: 45,
                        borderRadius: 15,
                        showOuterWhiteBorder: true,
                        showOnlineDot: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GuideSearchBar(
              placeholder: 'Search tourist spots, food, activities...',
              readOnly: true,
              onTap: () {
                controller.setDestinationCategory(DestinationFilter.allSpots);
                controller.go(AppScreen.explore);
              },
            ),
          ),
          const SizedBox(height: 22),
          SectionTitleRow(
            eyebrow: 'HANDPICKED LOCAL GEMS',
            title: 'Featured in Cantilan',
            actionLabel: 'See all',
            onAction: () => controller.go(AppScreen.explore),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 204,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
              itemCount: featured.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final spot = featured[index];
                final liked = controller.isDestinationFavorite(spot.id);
                return _DestinationMiniCard(
                  destination: spot,
                  liked: liked,
                  onToggleLike: () =>
                      controller.toggleDestinationFavorite(spot.id),
                  onTap: () => controller.openDestination(spot),
                );
              },
            ),
          ),
          const SizedBox(height: 22),
          const SectionTitleRow(
            eyebrow: 'DISCOVER YOUR WAY',
            title: 'Explore Categories',
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 82,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _CategoryTile(
                  icon: Icons.explore_outlined,
                  label: 'Tourist Spots',
                  onTap: () => controller.go(AppScreen.explore),
                ),
                const SizedBox(width: 8),
                _CategoryTile(
                  icon: Icons.star_outline_rounded,
                  label: 'Local Food',
                  onTap: () => controller.go(AppScreen.food),
                ),
                const SizedBox(width: 8),
                _CategoryTile(
                  icon: Icons.groups_outlined,
                  label: 'Activities',
                  onTap: () => controller.go(AppScreen.activities),
                ),
                const SizedBox(width: 8),
                _CategoryTile(
                  icon: Icons.person_outline_rounded,
                  label: 'Local Guides',
                  onTap: () => controller.go(AppScreen.guides),
                ),
                const SizedBox(width: 8),
                _CategoryTile(
                  icon: Icons.map_outlined,
                  label: 'Map',
                  onTap: () => controller.go(AppScreen.map),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _AiConciergeBanner(onTap: () => controller.go(AppScreen.ai)),
          const SizedBox(height: 22),
          SectionTitleRow(
            eyebrow: 'CURATED FOR YOU',
            title: 'Recommended For You',
            actionLabel: 'See all',
            onAction: () => controller.go(AppScreen.explore),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _RecommendedFeatureCard(
              liked: controller.isDestinationFavorite('ayoke-island'),
              onToggleLike: () =>
                  controller.toggleDestinationFavorite('ayoke-island'),
              onTap: () => controller.openDestinationById('ayoke-island'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DestinationMiniCard extends StatelessWidget {
  const _DestinationMiniCard({
    required this.destination,
    required this.liked,
    required this.onToggleLike,
    required this.onTap,
  });

  final TouristDestination destination;
  final bool liked;
  final VoidCallback onToggleLike;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 188,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                GuideNetworkImage(
                  url: destination.image,
                  width: 188,
                  height: 112,
                ),
                Positioned(
                  top: 9,
                  right: 9,
                  child: GestureDetector(
                    onTap: onToggleLike,
                    child: Container(
                      width: 31,
                      height: 31,
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.90),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        liked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 16,
                        color: liked ? AppColors.coral : AppColors.ink,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.heading(14.5),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          destination.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(10.5, color: AppColors.muted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          destination.distance,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(
                            10,
                            color: AppColors.teal800,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      RatingBadge(value: destination.rating, fontSize: 11),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 22, color: AppColors.teal800),
                const SizedBox(height: 7),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(9.5, weight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AiConciergeBanner extends StatelessWidget {
  const _AiConciergeBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        gradient: AppColors.aiBannerGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.teal900.withValues(alpha: 0.22),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -60,
            bottom: -90,
            child: SizedBox(
              width: 180,
              height: 180,
              child: CustomPaint(painter: _BannerDashedCirclePainter()),
            ),
          ),
          Positioned(
            right: 26,
            top: 28,
            child: Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.white, Color(0xFFB8EBE3)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.white.withValues(alpha: 0.08),
                    spreadRadius: 12,
                  ),
                  BoxShadow(
                    color: AppColors.white.withValues(alpha: 0.04),
                    spreadRadius: 25,
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                size: 27,
                color: AppColors.teal950,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CANTILAN TRAVEL CONCIERGE',
                  style: AppText.eyebrow(
                    size: 9,
                    color: const Color(0xFF9EE0D6),
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'Not sure where\nto go?',
                  style: AppText.heading(
                    24,
                    color: AppColors.white,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 220,
                  child: Text(
                    'Find the best places and activities around town.',
                    style: AppText.body(
                      11.5,
                      color: AppColors.white.withValues(alpha: 0.76),
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                GuideButton(
                  variant: GuideButtonVariant.dark,
                  minHeight: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  onPressed: onTap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Ask GuideGo AI',
                        style: AppText.body(
                          12.5,
                          color: AppColors.teal950,
                          weight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerDashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    const count = 36;
    const step = (2 * math.pi) / count;
    for (var i = 0; i < count; i++) {
      canvas.drawArc(
        Rect.fromLTWH(0, 0, size.width, size.height),
        i * step,
        step * 0.55,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RecommendedFeatureCard extends StatelessWidget {
  const _RecommendedFeatureCard({
    required this.liked,
    required this.onToggleLike,
    required this.onTap,
  });

  final bool liked;
  final VoidCallback onToggleLike;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 255,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppShadows.card,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const GuideNetworkImage(url: AppPhotos.lagoon),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.28, 1.0],
                  colors: [
                    Colors.transparent,
                    const Color(0xFF04282E).withValues(alpha: 0.92),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: onToggleLike,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.92),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    liked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 18,
                    color: liked ? AppColors.coral : AppColors.ink,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 17,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOP PICK · NATURE',
                    style: AppText.eyebrow(
                      size: 9,
                      color: const Color(0xFFA7E3DA),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Ayoke Island',
                    style: AppText.heading(23, color: AppColors.white),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'A peaceful island escape with clear water, coconut palms, and quiet beaches.',
                    style: AppText.body(
                      12,
                      color: AppColors.white.withValues(alpha: 0.88),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: AppColors.white,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                'Cantilan, Surigao del Sur',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.body(
                                  11,
                                  color: AppColors.white.withValues(alpha: 0.92),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const RatingBadge(value: '4.9'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
