import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/map_canvas.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  bool _mapMode = false;
  bool _sortByNearest = false;
  String _query = '';
  int _mapSelectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final category = widget.controller.destinationCategory;
    var filtered = category == DestinationFilter.allSpots
        ? List<TouristDestination>.from(cantilanDestinations)
        : cantilanDestinations.where((d) => d.category == category).toList();

    if (_query.trim().isNotEmpty) {
      final q = _query.trim().toLowerCase();
      filtered = filtered
          .where(
            (d) =>
                d.name.toLowerCase().contains(q) ||
                d.location.toLowerCase().contains(q) ||
                d.description.toLowerCase().contains(q),
          )
          .toList();
    }

    if (_sortByNearest) {
      filtered.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    }

    final safeMapIndex = filtered.isEmpty
        ? 0
        : _mapSelectedIndex.clamp(0, filtered.length - 1);
    final featuredDestination =
        filtered.isNotEmpty ? filtered[safeMapIndex] : cantilanDestinations.first;

    return GuideScreenShell(
      current: AppScreen.explore,
      onNavigate: widget.controller.go,
      showBottomNav: true,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DISCOVER THE MUNICIPALITY',
                  style: AppText.eyebrow(size: 10),
                ),
                const SizedBox(height: 4),
                Text('Tourist Spots in Cantilan', style: AppText.heading(28)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: GuideSearchBar(
                        placeholder: 'Where do you want to go?',
                        onChanged: (v) => setState(() {
                          _query = v;
                          _mapSelectedIndex = 0;
                        }),
                      ),
                    ),
                    const SizedBox(width: 9),
                    GuideIconSquareButton(
                      icon: Icons.filter_list_rounded,
                      size: 48,
                      backgroundColor: AppColors.teal800,
                      iconColor: AppColors.white,
                      showBorder: false,
                      semanticLabel: 'Cycle category filter',
                      onTap: () {
                        final values = DestinationFilter.values;
                        final next =
                            values[(values.indexOf(category) + 1) % values.length];
                        widget.controller.setDestinationCategory(next);
                        setState(() => _mapSelectedIndex = 0);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _SegmentChip(
                            label: 'List',
                            active: !_mapMode,
                            onTap: () => setState(() => _mapMode = false),
                          ),
                          _SegmentChip(
                            label: 'Map',
                            icon: Icons.map_outlined,
                            active: _mapMode,
                            onTap: () => setState(() => _mapMode = true),
                          ),
                        ],
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () =>
                          setState(() => _sortByNearest = !_sortByNearest),
                      icon: const Icon(
                        Icons.tune_rounded,
                        size: 16,
                        color: AppColors.teal800,
                      ),
                      label: Text(
                        _sortByNearest ? 'Nearest' : 'Sort',
                        style: AppText.body(
                          12,
                          color: AppColors.teal800,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              itemCount: DestinationFilter.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = DestinationFilter.values[index];
                final active = category == item;
                return GestureDetector(
                  onTap: () {
                    widget.controller.setDestinationCategory(item);
                    setState(() => _mapSelectedIndex = 0);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? AppColors.teal800 : AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active ? AppColors.teal800 : AppColors.line,
                      ),
                    ),
                    child: Text(
                      item.label,
                      style: AppText.body(
                        11.5,
                        color: active ? AppColors.white : AppColors.muted,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_mapMode)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: SizedBox(
                  height: 460,
                  child: StylizedCantilanMap(
                    pins: [
                      for (var i = 0; i < filtered.take(4).length; i++)
                        StylizedMapPin(
                          xFraction: const [0.32, 0.64, 0.44, 0.72][i],
                          yFraction: const [0.28, 0.36, 0.58, 0.64][i],
                          icon: Icons.location_on_rounded,
                          color: AppColors.teal800,
                          selected: safeMapIndex == i,
                          semanticLabel: 'View ${filtered[i].name}',
                          onTap: () => setState(() => _mapSelectedIndex = i),
                        ),
                    ],
                    overlayChildren: [
                      Positioned(
                        left: 12,
                        right: 12,
                        bottom: 12,
                        child: GestureDetector(
                          onTap: () => widget.controller
                              .openDestination(featuredDestination),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: AppShadows.card,
                            ),
                            child: Row(
                              children: [
                                GuideNetworkImage(
                                  url: featuredDestination.image,
                                  width: 68,
                                  height: 54,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        featuredDestination.name,
                                        style: AppText.heading(14),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              '${featuredDestination.distance} · ',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppText.body(
                                                11,
                                                color: AppColors.muted,
                                              ),
                                            ),
                                          ),
                                          RatingBadge(
                                            value: featuredDestination.rating,
                                            fontSize: 11,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.teal800,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category == DestinationFilter.allSpots
                        ? 'EXPLORE ALL OF CANTILAN'
                        : '${category.label.toUpperCase()} IN CANTILAN',
                    style: AppText.eyebrow(size: 9),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${filtered.length} places to discover',
                    style: AppText.heading(16),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Tap any destination to see photos, visitor information, and available activities.',
                    style: AppText.body(11, color: AppColors.muted),
                  ),
                  const SizedBox(height: 16),
                  if (filtered.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          'No matching Cantilan spots found.',
                          style: AppText.body(13, color: AppColors.muted),
                        ),
                      ),
                    )
                  else
                    for (final spot in filtered) ...[
                      ExploreDestinationCard(
                        destination: spot,
                        liked: widget.controller.isDestinationFavorite(spot.id),
                        onToggleLike: () => widget.controller
                            .toggleDestinationFavorite(spot.id),
                        onTap: () => widget.controller.openDestination(spot),
                      ),
                      const SizedBox(height: 16),
                    ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SegmentChip extends StatelessWidget {
  const _SegmentChip({
    required this.label,
    required this.active,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 13),
        decoration: BoxDecoration(
          color: active ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: active ? AppShadows.soft : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 15,
                color: active ? AppColors.teal900 : AppColors.muted,
              ),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: AppText.body(
                11.5,
                color: active ? AppColors.teal900 : AppColors.muted,
                weight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DestinationDetailScreen extends StatefulWidget {
  const DestinationDetailScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<DestinationDetailScreen> createState() =>
      _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  int _activePhotoIndex = 0;

  @override
  Widget build(BuildContext context) {
    final d = widget.controller.selectedDestination;
    final liked = widget.controller.isDestinationFavorite(d.id);
    final safeIdx = _activePhotoIndex.clamp(0, d.gallery.length - 1);
    final topPad = MediaQuery.paddingOf(context).top;

    return GuideScreenShell(
      current: AppScreen.destination,
      onNavigate: widget.controller.go,
      topSafeArea: false,
      stickyFooter: GuideButton(
        expand: true,
        onPressed: () => widget.controller.go(AppScreen.guides),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                'Find a Guide for This Destination',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.body(
                  14,
                  color: AppColors.white,
                  weight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right_rounded, size: 19),
          ],
        ),
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 315,
            child: Stack(
              fit: StackFit.expand,
              children: [
                GuideNetworkImage(url: d.gallery[safeIdx]),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.5, 1.0],
                      colors: [
                        const Color(0xFF042226).withValues(alpha: 0.34),
                        Colors.transparent,
                        const Color(0xFF032227).withValues(alpha: 0.28),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 14 + topPad,
                  left: 18,
                  child: GlassIconButton(
                    icon: Icons.arrow_back_rounded,
                    semanticLabel: 'Go back',
                    onTap: () => widget.controller.goBack(AppScreen.explore),
                  ),
                ),
                Positioned(
                  top: 14 + topPad,
                  right: 66,
                  child: GlassIconButton(
                    icon: Icons.send_outlined,
                    semanticLabel: 'Share destination',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Link copied for ${d.name} in Cantilan!'),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 14 + topPad,
                  right: 18,
                  child: GlassIconButton(
                    icon: liked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    iconColor: liked ? const Color(0xFFFF8D82) : AppColors.white,
                    semanticLabel: 'Favorite destination',
                    onTap: () =>
                        widget.controller.toggleDestinationFavorite(d.id),
                  ),
                ),
                Positioned(
                  right: 17,
                  bottom: 28,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF052B30).withValues(alpha: 0.58),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.image_outlined,
                          size: 14,
                          color: AppColors.white,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '${safeIdx + 1} / ${d.gallery.length}',
                          style: AppText.body(11, color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -16),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(d.eyebrow, style: AppText.eyebrow(size: 10)),
                            const SizedBox(height: 4),
                            Text(d.name, style: AppText.heading(25)),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 15,
                                  color: AppColors.muted,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    d.location,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppText.body(12, color: AppColors.muted),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 74,
                        height: 62,
                        decoration: BoxDecoration(
                          color: AppColors.teal50,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(d.rating, style: AppText.heading(18)),
                            const SizedBox(height: 2),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 12,
                                  color: AppColors.sand,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  'rating',
                                  style: AppText.body(9, color: AppColors.muted),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickFactBox(
                          icon: Icons.schedule_rounded,
                          title: 'Best visiting time',
                          subtitle: d.bestTime,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: _QuickFactBox(
                          icon: Icons.map_outlined,
                          title: d.travelTime,
                          subtitle: d.distance,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('About This Place', style: AppText.heading(17)),
                  const SizedBox(height: 8),
                  Text(
                    d.about,
                    style: AppText.body(13, color: AppColors.muted, height: 1.6),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.teal50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: AppColors.teal800,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Local visitor tip',
                                style: AppText.body(11, weight: FontWeight.w700),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                d.tips,
                                style: AppText.body(
                                  10.5,
                                  color: AppColors.muted,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('PHOTO HIGHLIGHTS', style: AppText.eyebrow(size: 9.5)),
                  const SizedBox(height: 2),
                  Text('See ${d.name}', style: AppText.heading(17)),
                  const SizedBox(height: 11),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 155,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 135,
                            child: GestureDetector(
                              onTap: () => setState(() => _activePhotoIndex = 0),
                              child: GuideNetworkImage(
                                url: d.gallery[0],
                                height: 155,
                              ),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            flex: 100,
                            child: Column(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () =>
                                        setState(() => _activePhotoIndex = 1),
                                    child: GuideNetworkImage(
                                      url: d.gallery[
                                          d.gallery.length > 1 ? 1 : 0],
                                      width: double.infinity,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () =>
                                        setState(() => _activePhotoIndex = 2),
                                    child: GuideNetworkImage(
                                      url: d.gallery[
                                          d.gallery.length > 2 ? 2 : 0],
                                      width: double.infinity,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  SectionTitleRow(
                    eyebrow: 'FLAVORS OF CANTILAN',
                    title: 'What to Eat',
                    actionLabel: 'See all',
                    horizontalPadding: 0,
                    onAction: () => widget.controller.go(AppScreen.food),
                  ),
                  const SizedBox(height: 11),
                  SizedBox(
                    height: 184,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 2,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final food = cantilanFoods[index];
                        return GestureDetector(
                          onTap: () => widget.controller.openFood(food),
                          child: Container(
                            width: 210,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: AppColors.line),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GuideNetworkImage(
                                  url: food.image,
                                  width: 210,
                                  height: 92,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        food.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppText.body(
                                          12,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        food.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppText.body(
                                          10,
                                          color: AppColors.muted,
                                          height: 1.35,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        '${food.place} · ${food.price}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppText.body(
                                          9,
                                          color: AppColors.teal700,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  SectionTitleRow(
                    eyebrow: 'MAKE A DAY OF IT',
                    title: 'Things to Do',
                    actionLabel: 'See all',
                    horizontalPadding: 0,
                    onAction: () => widget.controller.go(AppScreen.activities),
                  ),
                  const SizedBox(height: 11),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: d.activities.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1.85,
                    ),
                    itemBuilder: (context, index) {
                      final activity = d.activities[index];
                      final icons = [
                        Icons.explore_outlined,
                        Icons.image_outlined,
                        Icons.groups_outlined,
                      ];
                      return InkWell(
                        onTap: () =>
                            widget.controller.openActivity(cantilanActivities[0]),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.teal50,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.line),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                icons[index % 3],
                                size: 18,
                                color: AppColors.teal800,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                activity,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.body(
                                  10.5,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Locally recommended',
                                style: AppText.body(8.5, color: AppColors.muted),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  SectionTitleRow(
                    eyebrow: 'PLAN YOUR ROUTE',
                    title: 'How to Get There',
                    actionLabel: 'Open map',
                    horizontalPadding: 0,
                    onAction: () => widget.controller.go(AppScreen.map),
                  ),
                  const SizedBox(height: 11),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 128,
                      child: StylizedCantilanMap(
                        showUserDot: true,
                        pins: [
                          StylizedMapPin(
                            xFraction: 0.52,
                            yFraction: 0.48,
                            icon: Icons.location_on_rounded,
                            color: AppColors.teal800,
                            onTap: () => widget.controller.go(AppScreen.map),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.map_outlined,
                        size: 16,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${d.distance} · ${d.travelTime}',
                          style: AppText.body(11, color: AppColors.muted),
                        ),
                      ),
                      GuideButton(
                        minHeight: 36,
                        borderRadius: 11,
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        onPressed: () => widget.controller.go(AppScreen.map),
                        child: Text(
                          'Get Directions',
                          style: AppText.body(
                            11,
                            color: AppColors.white,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  SectionTitleRow(
                    eyebrow: 'EXPLORE LIKE A LOCAL',
                    title: 'Available Local Guides',
                    actionLabel: 'See all',
                    horizontalPadding: 0,
                    onAction: () => widget.controller.go(AppScreen.guides),
                  ),
                  const SizedBox(height: 6),
                  for (var i = 0; i < 2; i++)
                    GuideCompactRow(
                      guide: cantilanGuides[i],
                      showDivider: i == 0,
                      onView: () => widget.controller.openGuide(cantilanGuides[i]),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickFactBox extends StatelessWidget {
  const _QuickFactBox({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.teal700),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(11, weight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(10, color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
