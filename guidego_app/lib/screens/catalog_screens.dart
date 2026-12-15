import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class FoodScreen extends StatefulWidget {
  const FoodScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {
  String _category = 'Local Dishes';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final items = cantilanFoods.where((f) {
      final matchesCat = _category == 'Local Dishes' ||
          f.categories.contains(_category);
      final matchesQuery = _query.trim().isEmpty ||
          f.name.toLowerCase().contains(_query.trim().toLowerCase()) ||
          f.place.toLowerCase().contains(_query.trim().toLowerCase());
      return matchesCat && matchesQuery;
    }).toList();

    final displayItems = items.isEmpty && _query.trim().isEmpty
        ? cantilanFoods
        : items;

    return GuideScreenShell(
      current: AppScreen.food,
      onNavigate: widget.controller.go,
      showBottomNav: true,
      child: Column(
        children: [
          GuideTopBar(
            title: '',
            onBack: () => widget.controller.goBack(AppScreen.home),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('TASTE THE TOWN', style: AppText.eyebrow(size: 10)),
                      const SizedBox(height: 4),
                      Text(
                        'Local Food in Cantilan',
                        style: AppText.heading(27, height: 1.15),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        'Discover coastal flavors and Surigaonon delicacies prepared by local cooks.',
                        style: AppText.body(
                          12,
                          color: AppColors.muted,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 15),
                      GuideSearchBar(
                        placeholder: 'Search dishes or places...',
                        onChanged: (v) => setState(() => _query = v),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 62,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    itemCount: foodFilterCategories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = foodFilterCategories[index];
                      final active = _category == cat;
                      return GestureDetector(
                        onTap: () => setState(() => _category = cat),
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
                            cat,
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (final food in displayItems) ...[
                        _FoodCatalogCard(
                          food: food,
                          onTap: () => widget.controller.openFood(food),
                        ),
                        const SizedBox(height: 15),
                      ],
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

class _FoodCatalogCard extends StatelessWidget {
  const _FoodCatalogCard({required this.food, required this.onTap});

  final LocalFood food;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  url: food.image,
                  width: double.infinity,
                  height: 165,
                ),
                Positioned(
                  right: 11,
                  bottom: 11,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: AppShadows.soft,
                    ),
                    child: RatingBadge(value: food.rating),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(food.name, style: AppText.heading(16)),
                  const SizedBox(height: 5),
                  Text(
                    food.description,
                    style: AppText.body(11.5, color: AppColors.muted, height: 1.5),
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
                              size: 13,
                              color: AppColors.teal800,
                            ),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                food.place,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.body(
                                  10.5,
                                  color: AppColors.teal800,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        food.price,
                        style: AppText.body(11.5, weight: FontWeight.w700),
                      ),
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

class FoodDetailScreen extends StatelessWidget {
  const FoodDetailScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  Widget build(BuildContext context) {
    final food = controller.selectedFood;
    final liked = controller.isFoodFavorite(food.id);
    final topPad = MediaQuery.paddingOf(context).top;

    return GuideScreenShell(
      current: AppScreen.foodDetail,
      onNavigate: controller.go,
      topSafeArea: false,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 270,
            child: Stack(
              fit: StackFit.expand,
              children: [
                GuideNetworkImage(url: food.image),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF042226).withValues(alpha: 0.3),
                        Colors.transparent,
                        const Color(0xFF032227).withValues(alpha: 0.25),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 14 + topPad,
                  left: 18,
                  child: GlassIconButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => controller.goBack(AppScreen.food),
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
                    onTap: () => controller.toggleFoodFavorite(food.id),
                  ),
                ),
              ],
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -16),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(food.eyebrow, style: AppText.eyebrow(size: 10)),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(food.name, style: AppText.heading(25)),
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
                                    food.place,
                                    style:
                                        AppText.body(12, color: AppColors.muted),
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
                            Text(food.rating, style: AppText.heading(18)),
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
                                  '${food.reviews} rev',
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
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('About the Dish', style: AppText.heading(17)),
                  const SizedBox(height: 8),
                  Text(
                    food.about,
                    style: AppText.body(13, color: AppColors.muted, height: 1.6),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _FoodFactTile(
                          label: 'PRICE RANGE',
                          value: food.price,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _FoodFactTile(
                          label: 'BEST TIME',
                          value: food.bestTime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('Where to Try It', style: AppText.heading(17)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.teal50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: AppColors.teal800,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${food.place} food stalls',
                                style: AppText.body(11.5, weight: FontWeight.w700),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                food.placeDetail,
                                style: AppText.body(10, color: AppColors.muted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 13),
                  GuideButton(
                    expand: true,
                    minHeight: 44,
                    onPressed: () => controller.go(AppScreen.map),
                    child: const Text('Show on Map'),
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

class _FoodFactTile extends StatelessWidget {
  const _FoodFactTile({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.eyebrow(size: 8, color: AppColors.muted)),
          const SizedBox(height: 4),
          Text(value, style: AppText.body(12.5, weight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  String _category = 'Nature';

  @override
  Widget build(BuildContext context) {
    final filtered = cantilanActivities
        .where((a) => a.categories.contains(_category))
        .toList();
    final items = filtered.isEmpty ? cantilanActivities : filtered;

    return GuideScreenShell(
      current: AppScreen.activities,
      onNavigate: widget.controller.go,
      showBottomNav: true,
      child: Column(
        children: [
          GuideTopBar(
            title: '',
            onBack: () => widget.controller.goBack(AppScreen.home),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MAKE MEMORIES LOCALLY',
                        style: AppText.eyebrow(size: 10),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Things to Do in Cantilan',
                        style: AppText.heading(27, height: 1.15),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        'From island mornings to cultural food walks, experience Cantilan at a local pace.',
                        style: AppText.body(
                          12,
                          color: AppColors.muted,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 62,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    itemCount: activityFilterCategories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = activityFilterCategories[index];
                      final active = _category == cat;
                      return GestureDetector(
                        onTap: () => setState(() => _category = cat),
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
                            cat,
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (final act in items) ...[
                        _ActivityCatalogCard(
                          activity: act,
                          onTap: () => widget.controller.openActivity(act),
                        ),
                        const SizedBox(height: 15),
                      ],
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

class _ActivityCatalogCard extends StatelessWidget {
  const _ActivityCatalogCard({required this.activity, required this.onTap});

  final CantilanActivity activity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            GuideNetworkImage(
              url: activity.image,
              width: double.infinity,
              height: 155,
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.location.toUpperCase(),
                    style: AppText.eyebrow(size: 9),
                  ),
                  const SizedBox(height: 4),
                  Text(activity.name, style: AppText.heading(16)),
                  const SizedBox(height: 4),
                  Text(
                    activity.description,
                    style: AppText.body(11.5, color: AppColors.muted, height: 1.45),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 14,
                        color: AppColors.teal800,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        activity.duration,
                        style: AppText.body(
                          10.5,
                          color: AppColors.teal800,
                          weight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.explore_outlined,
                        size: 14,
                        color: AppColors.teal800,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        activity.level,
                        style: AppText.body(
                          10.5,
                          color: AppColors.teal800,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Recommended spot: ${activity.location}',
                    style: AppText.body(10, color: AppColors.muted),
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

class ActivityDetailScreen extends StatelessWidget {
  const ActivityDetailScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  Widget build(BuildContext context) {
    final a = controller.selectedActivity;
    final liked = controller.isActivityFavorite(a.id);
    final guide = cantilanGuides.firstWhere(
      (g) => g.id == a.recommendedGuideId,
      orElse: () => cantilanGuides.first,
    );
    final topPad = MediaQuery.paddingOf(context).top;

    return GuideScreenShell(
      current: AppScreen.activityDetail,
      onNavigate: controller.go,
      topSafeArea: false,
      stickyFooter: GuideButton(
        expand: true,
        onPressed: () => controller.go(AppScreen.guides),
        child: const Text('Find a Local Guide'),
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 270,
            child: Stack(
              fit: StackFit.expand,
              children: [
                GuideNetworkImage(url: a.image),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF042226).withValues(alpha: 0.3),
                        Colors.transparent,
                        const Color(0xFF032227).withValues(alpha: 0.25),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 14 + topPad,
                  left: 18,
                  child: GlassIconButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => controller.goBack(AppScreen.activities),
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
                    onTap: () => controller.toggleActivityFavorite(a.id),
                  ),
                ),
              ],
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -16),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(a.eyebrow, style: AppText.eyebrow(size: 10)),
                  const SizedBox(height: 5),
                  Text(a.name, style: AppText.heading(25)),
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
                          a.fullLocation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(12, color: AppColors.muted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _ActivityFactBox(
                          icon: Icons.schedule_rounded,
                          title: a.duration,
                          subtitle: 'Recommended duration',
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: _ActivityFactBox(
                          icon: Icons.explore_outlined,
                          title: a.level,
                          subtitle: a.levelNote,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('What You’ll Experience', style: AppText.heading(17)),
                  const SizedBox(height: 8),
                  Text(
                    a.experience,
                    style: AppText.body(13, color: AppColors.muted, height: 1.6),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('What to Bring', style: AppText.heading(17)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: a.whatToBring.map((item) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.teal50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          item,
                          style: AppText.body(
                            11,
                            color: AppColors.teal800,
                            weight: FontWeight.w700,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text(
                    'Recommended for This Activity',
                    style: AppText.heading(17),
                  ),
                  const SizedBox(height: 6),
                  GuideCompactRow(
                    guide: guide,
                    showDivider: false,
                    onView: () => controller.openGuide(guide),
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

class _ActivityFactBox extends StatelessWidget {
  const _ActivityFactBox({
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
                Text(title, style: AppText.body(11.5, weight: FontWeight.w700)),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(9.5, color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
