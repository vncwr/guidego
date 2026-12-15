import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/map_canvas.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  int? _selectedPinIndex = 0;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;

    final pinCards = [
      (
        eyebrow: 'ISLAND · 8.4 KM',
        title: 'Ayoke Island',
        rating: '4.9',
        image: AppPhotos.palawan,
        cta: 'View Details',
        onTap: () => widget.controller.openDestinationById('ayoke-island'),
      ),
      (
        eyebrow: 'LOCAL FOOD · 0.8 KM',
        title: 'Surigao-style Kinilaw',
        rating: '4.8',
        image: AppPhotos.kinilaw,
        cta: 'View Dish',
        onTap: () => widget.controller.openFood(cantilanFoods.first),
      ),
      (
        eyebrow: 'ACTIVITY · 1.6 KM',
        title: 'Cantilan River Paddle',
        rating: '4.8',
        image: AppPhotos.river,
        cta: 'View Activity',
        onTap: () => widget.controller.openActivity(cantilanActivities[1]),
      ),
      (
        eyebrow: 'LOCAL GUIDE · VERIFIED',
        title: 'Mara Dela Cruz',
        rating: '4.9',
        image: AppPhotos.boat,
        cta: 'View Profile',
        onTap: () => widget.controller.openGuide(cantilanGuides.first),
      ),
    ];

    final activeCard =
        _selectedPinIndex != null ? pinCards[_selectedPinIndex!] : null;

    return GuideScreenShell(
      current: AppScreen.map,
      onNavigate: widget.controller.go,
      showBottomNav: true,
      topSafeArea: false,
      backgroundColor: AppColors.mapLand,
      child: Stack(
        children: [
          Positioned.fill(
            child: StylizedCantilanMap(
              landColor: AppColors.mapLand,
              seaColor: AppColors.mapWater,
              showPlaceLabels: true,
              pins: [
                StylizedMapPin(
                  xFraction: 0.62,
                  yFraction: 0.37,
                  icon: Icons.location_on_rounded,
                  color: AppColors.teal800,
                  selected: _selectedPinIndex == 0,
                  semanticLabel: 'Ayoke Island marker',
                  onTap: () => setState(() => _selectedPinIndex = 0),
                ),
                StylizedMapPin(
                  xFraction: 0.30,
                  yFraction: 0.52,
                  icon: Icons.star_rounded,
                  color: AppColors.coral,
                  selected: _selectedPinIndex == 1,
                  semanticLabel: 'Local food marker',
                  onTap: () => setState(() => _selectedPinIndex = 1),
                ),
                StylizedMapPin(
                  xFraction: 0.45,
                  yFraction: 0.62,
                  icon: Icons.explore_rounded,
                  color: AppColors.mapActivityBlue,
                  selected: _selectedPinIndex == 2,
                  semanticLabel: 'Activity marker',
                  onTap: () => setState(() => _selectedPinIndex = 2),
                ),
                StylizedMapPin(
                  xFraction: 0.22,
                  yFraction: 0.36,
                  icon: Icons.person_rounded,
                  color: AppColors.mapGuidePurple,
                  selected: _selectedPinIndex == 3,
                  semanticLabel: 'Local guide marker',
                  onTap: () => setState(() => _selectedPinIndex = 3),
                ),
              ],
            ),
          ),
          Positioned(
            top: 12 + topPad,
            left: 14,
            right: 14,
            child: Column(
              children: [
                Row(
                  children: [
                    GuideIconSquareButton(
                      icon: Icons.arrow_back_rounded,
                      onTap: () => widget.controller.goBack(AppScreen.home),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.94),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: AppShadows.soft,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CANTILAN, SURIGAO DEL SUR',
                              style: AppText.eyebrow(size: 8.5),
                            ),
                            Text('Explore Cantilan', style: AppText.heading(16)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Expanded(
                      child: GuideSearchBar(
                        placeholder: 'Search around Cantilan...',
                      ),
                    ),
                    const SizedBox(width: 8),
                    GuideIconSquareButton(
                      icon: Icons.filter_list_rounded,
                      size: 48,
                      backgroundColor: AppColors.teal800,
                      iconColor: AppColors.white,
                      showBorder: false,
                      onTap: () => setState(
                        () => _selectedPinIndex =
                            ((_selectedPinIndex ?? -1) + 1) % pinCards.length,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _LegendItem(color: AppColors.teal800, label: 'Spots'),
                      _LegendItem(color: AppColors.coral, label: 'Food'),
                      _LegendItem(
                        color: AppColors.mapActivityBlue,
                        label: 'Activities',
                      ),
                      _LegendItem(
                        color: AppColors.mapGuidePurple,
                        label: 'Guides',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 17,
            bottom: activeCard != null ? 156 : 22,
            child: Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              elevation: 4,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  setState(() => _selectedPinIndex = 0);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Centered on Cantilan, Surigao del Sur.'),
                    ),
                  );
                },
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(
                    Icons.my_location_rounded,
                    color: AppColors.userDotBlue,
                    size: 21,
                  ),
                ),
              ),
            ),
          ),
          if (activeCard != null)
            Positioned(
              left: 13,
              right: 13,
              bottom: 15,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: AppShadows.card,
                ),
                child: Stack(
                  children: [
                    Row(
                      children: [
                        GuideNetworkImage(
                          url: activeCard.image,
                          width: 98,
                          height: 108,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                activeCard.eyebrow,
                                style: AppText.eyebrow(size: 8.5),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                activeCard.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.heading(15.5),
                              ),
                              const SizedBox(height: 3),
                              RatingBadge(value: activeCard.rating),
                              const SizedBox(height: 10),
                              GuideButton(
                                minHeight: 34,
                                borderRadius: 10,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 13),
                                onPressed: activeCard.onTap,
                                child: Text(
                                  activeCard.cta,
                                  style: AppText.body(
                                    11,
                                    color: AppColors.white,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedPinIndex = null),
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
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

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: AppText.body(10, color: AppColors.muted)),
      ],
    );
  }
}

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  String _tab = 'Tourist Spots';
  static const _tabs = ['Tourist Spots', 'Food', 'Activities', 'Guides'];

  @override
  Widget build(BuildContext context) {
    final favSpots = widget.controller.favoriteDestinations;
    final favFoods = widget.controller.favoriteFoods;
    final favActivities = widget.controller.favoriteActivities;
    final favGuides = widget.controller.favoriteGuides;

    return GuideScreenShell(
      current: AppScreen.favorites,
      onNavigate: widget.controller.go,
      showBottomNav: true,
      child: Column(
        children: [
          GuideTopBar(
            title: '',
            onBack: () => widget.controller.goBack(AppScreen.profile),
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
                      Text('SAVED FOR LATER', style: AppText.eyebrow(size: 10)),
                      const SizedBox(height: 4),
                      Text('My Favorites', style: AppText.heading(27)),
                      const SizedBox(height: 6),
                      Text(
                        'Your personal collection of Cantilan places, flavors, activities, and people.',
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
                    itemCount: _tabs.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final tab = _tabs[index];
                      final active = _tab == tab;
                      return GestureDetector(
                        onTap: () => setState(() => _tab = tab),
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
                            tab,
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
                  child: _tab == 'Tourist Spots'
                      ? (favSpots.isEmpty
                          ? const _FavoritesEmpty(label: 'tourist spots')
                          : Column(
                              children: [
                                for (final spot in favSpots) ...[
                                  ExploreDestinationCard(
                                    destination: spot,
                                    liked: true,
                                    onToggleLike: () => widget.controller
                                        .toggleDestinationFavorite(spot.id),
                                    onTap: () =>
                                        widget.controller.openDestination(spot),
                                  ),
                                  const SizedBox(height: 15),
                                ],
                              ],
                            ))
                      : _tab == 'Food'
                          ? (favFoods.isEmpty
                              ? const _FavoritesEmpty(label: 'local dishes')
                              : Column(
                                  children: [
                                    for (final food in favFoods) ...[
                                      GestureDetector(
                                        onTap: () =>
                                            widget.controller.openFood(food),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius:
                                                BorderRadius.circular(19),
                                            border:
                                                Border.all(color: AppColors.line),
                                            boxShadow: AppShadows.soft,
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              GuideNetworkImage(
                                                url: food.image,
                                                width: double.infinity,
                                                height: 155,
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(14),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      food.name,
                                                      style:
                                                          AppText.heading(16),
                                                    ),
                                                    const SizedBox(height: 5),
                                                    Text(
                                                      food.description,
                                                      style: AppText.body(
                                                        11.5,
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
                                      ),
                                      const SizedBox(height: 15),
                                    ],
                                  ],
                                ))
                          : _tab == 'Activities'
                              ? (favActivities.isEmpty
                                  ? const _FavoritesEmpty(label: 'activities')
                                  : Column(
                                      children: [
                                        for (final act in favActivities) ...[
                                          GestureDetector(
                                            onTap: () => widget.controller
                                                .openActivity(act),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.white,
                                                borderRadius:
                                                    BorderRadius.circular(19),
                                                border: Border.all(
                                                  color: AppColors.line,
                                                ),
                                                boxShadow: AppShadows.soft,
                                              ),
                                              clipBehavior: Clip.antiAlias,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  GuideNetworkImage(
                                                    url: act.image,
                                                    width: double.infinity,
                                                    height: 155,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(14),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          act.location
                                                              .toUpperCase(),
                                                          style: AppText.eyebrow(
                                                            size: 9,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 4),
                                                        Text(
                                                          act.name,
                                                          style: AppText.heading(
                                                            16,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 4),
                                                        Text(
                                                          act.description,
                                                          style: AppText.body(
                                                            11.5,
                                                            color:
                                                                AppColors.muted,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                        ],
                                      ],
                                    ))
                              : (favGuides.isEmpty
                                  ? const _FavoritesEmpty(label: 'local guides')
                                  : Column(
                                      children: [
                                        for (final guide in favGuides) ...[
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: AppColors.line,
                                              ),
                                              boxShadow: AppShadows.soft,
                                            ),
                                            child: GuideCompactRow(
                                              guide: guide,
                                              showDivider: false,
                                              onView: () => widget.controller
                                                  .openGuide(guide),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                        ],
                                      ],
                                    )),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoritesEmpty extends StatelessWidget {
  const _FavoritesEmpty({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Text(
          'No saved $label yet. Tap the heart icon on any card to save it here.',
          textAlign: TextAlign.center,
          style: AppText.body(12.5, color: AppColors.muted),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.controller});

  final GuideGoController controller;

  void _showEditProfileSheet(BuildContext context) {
    final nameCtrl = TextEditingController(text: controller.userName);
    final emailCtrl = TextEditingController(text: controller.userEmail);
    final locCtrl = TextEditingController(text: controller.userLocation);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            20 + MediaQuery.viewInsetsOf(ctx).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit Profile', style: AppText.heading(20)),
              const SizedBox(height: 16),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: locCtrl,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              GuideButton(
                expand: true,
                onPressed: () {
                  controller.updateProfile(
                    name: nameCtrl.text,
                    email: emailCtrl.text,
                    location: locCtrl.text,
                  );
                  Navigator.of(ctx).pop();
                },
                child: const Text('Save Changes'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GuideScreenShell(
      current: AppScreen.profile,
      onNavigate: controller.go,
      showBottomNav: true,
      backgroundColor: AppColors.surface,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 21),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.teal50, AppColors.white],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR CANTILAN TRAVEL SPACE',
                  style: AppText.eyebrow(size: 10),
                ),
                const SizedBox(height: 3),
                Text('My Profile', style: AppText.heading(28)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    GuideAvatar(
                      initials: controller.userInitials,
                      palette: AvatarPalette.coral,
                      size: 76,
                      borderRadius: 25,
                      fontSize: 20,
                      showOuterWhiteBorder: true,
                      showOnlineDot: true,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.userName,
                            style: AppText.heading(19),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            controller.userEmail,
                            style: AppText.body(11.5, color: AppColors.muted),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 13,
                                color: AppColors.teal800,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  controller.userLocation,
                                  style: AppText.body(
                                    10.5,
                                    color: AppColors.teal800,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GuideButton(
                  expand: true,
                  minHeight: 42,
                  variant: GuideButtonVariant.secondary,
                  onPressed: () => _showEditProfileSheet(context),
                  child: const Text('Edit Profile'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MY GUIDEGO',
                  style: AppText.eyebrow(
                    size: 9,
                    color: const Color(0xFF8A999A),
                  ),
                ),
                const SizedBox(height: 6),
                _ProfileMenuRow(
                  icon: Icons.calendar_today_outlined,
                  label: 'My Bookings',
                  onTap: () => controller.go(AppScreen.bookings),
                ),
                _ProfileMenuRow(
                  icon: Icons.favorite_border_rounded,
                  label: 'Favorites',
                  onTap: () => controller.go(AppScreen.favorites),
                ),
                _ProfileMenuRow(
                  icon: Icons.notifications_none_rounded,
                  label: 'Notifications',
                  badgeCount: 3,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('3 unread Cantilan travel notifications.'),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),
                Text(
                  'GENERAL',
                  style: AppText.eyebrow(
                    size: 9,
                    color: const Color(0xFF8A999A),
                  ),
                ),
                const SizedBox(height: 6),
                _ProfileMenuRow(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('App settings (prototype).'),
                      ),
                    );
                  },
                ),
                _ProfileMenuRow(
                  icon: Icons.help_outline_rounded,
                  label: 'Help & Support',
                  onTap: () => controller.go(AppScreen.ai),
                ),
                _ProfileMenuRow(
                  icon: Icons.info_outline_rounded,
                  label: 'About GuideGo',
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'GuideGo',
                      applicationVersion: '1.0.0',
                      children: const [
                        Text(
                          'Your local travel companion for Cantilan, Surigao del Sur.',
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),
                _ProfileMenuRow(
                  icon: Icons.logout_rounded,
                  label: 'Log Out',
                  isDanger: true,
                  showDivider: false,
                  onTap: () => controller.setLogoutOpen(true),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    'GuideGo version 1.0 · Made for explorers',
                    style: AppText.body(
                      10,
                      color: const Color(0xFF9CA8AA),
                    ),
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

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.badgeCount,
    this.isDanger = false,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int? badgeCount;
  final bool isDanger;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          border: showDivider
              ? const Border(bottom: BorderSide(color: AppColors.line))
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isDanger ? AppColors.dangerBg : AppColors.white,
                borderRadius: BorderRadius.circular(11),
                boxShadow: isDanger ? null : AppShadows.soft,
              ),
              child: Icon(
                icon,
                size: 19,
                color: isDanger ? AppColors.danger : AppColors.teal800,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppText.body(
                  13,
                  color: isDanger ? AppColors.danger : AppColors.ink,
                  weight: FontWeight.w700,
                ),
              ),
            ),
            if (badgeCount != null) ...[
              Container(
                constraints: const BoxConstraints(minWidth: 22),
                height: 22,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.coral,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  '$badgeCount',
                  style: AppText.body(
                    10,
                    color: AppColors.white,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
            Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: isDanger ? AppColors.danger : const Color(0xFF9AA6A8),
            ),
          ],
        ),
      ),
    );
  }
}

class LogoutDialogOverlay extends StatelessWidget {
  const LogoutDialogOverlay({
    super.key,
    required this.onCancel,
    required this.onConfirm,
  });

  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF042226).withValues(alpha: 0.52),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onCancel,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              20,
              20,
              20 + MediaQuery.paddingOf(context).bottom,
            ),
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.dangerBg,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        size: 27,
                        color: AppColors.danger,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Leaving already?', style: AppText.heading(20)),
                    const SizedBox(height: 7),
                    Text(
                      'Are you sure you want to log out? Your saved trips will be waiting when you return.',
                      textAlign: TextAlign.center,
                      style: AppText.body(
                        12.5,
                        color: AppColors.muted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: GuideButton(
                            variant: GuideButtonVariant.secondary,
                            onPressed: onCancel,
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: GuideButton(
                            variant: GuideButtonVariant.danger,
                            onPressed: onConfirm,
                            child: const Text('Log Out'),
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
      ),
    );
  }
}
