import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class GuideListScreen extends StatefulWidget {
  const GuideListScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<GuideListScreen> createState() => _GuideListScreenState();
}

class _GuideListScreenState extends State<GuideListScreen> {
  String _query = '';
  bool _sortByPrice = false;

  @override
  Widget build(BuildContext context) {
    var list = cantilanGuides.where((g) {
      if (_query.trim().isEmpty) return true;
      final q = _query.trim().toLowerCase();
      return g.name.toLowerCase().contains(q) ||
          g.specialty.toLowerCase().contains(q) ||
          g.languages.toLowerCase().contains(q);
    }).toList();

    if (_sortByPrice) {
      list.sort((a, b) => a.startingPrice.compareTo(b.startingPrice));
    }

    return GuideScreenShell(
      current: AppScreen.guides,
      onNavigate: widget.controller.go,
      child: Column(
        children: [
          GuideTopBar(
            title: 'Local Guides in Cantilan',
            onBack: () => widget.controller.goBack(AppScreen.destination),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Meet verified Cantilan locals who know the coast, communities, food, and safest routes.',
                        style: AppText.body(
                          12.5,
                          color: AppColors.muted,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: GuideSearchBar(
                              placeholder: 'Search by name or specialty',
                              onChanged: (v) => setState(() => _query = v),
                            ),
                          ),
                          const SizedBox(width: 9),
                          GuideIconSquareButton(
                            icon: Icons.filter_list_rounded,
                            size: 48,
                            backgroundColor: AppColors.teal800,
                            iconColor: AppColors.white,
                            showBorder: false,
                            onTap: () =>
                                setState(() => _sortByPrice = !_sortByPrice),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: _query.trim().isEmpty
                                      ? '24'
                                      : '${list.length}',
                                  style: AppText.body(
                                    11.5,
                                    color: AppColors.ink,
                                    weight: FontWeight.w800,
                                  ),
                                ),
                                TextSpan(
                                  text: ' guides available',
                                  style: AppText.body(
                                    11.5,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                setState(() => _sortByPrice = !_sortByPrice),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.tune_rounded,
                                  size: 16,
                                  color: AppColors.teal800,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  _sortByPrice ? 'Lowest price' : 'Top rated',
                                  style: AppText.body(
                                    11.5,
                                    color: AppColors.teal800,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  color: AppColors.surface,
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                  child: Column(
                    children: [
                      for (var i = 0; i < list.length; i++) ...[
                        _GuideListCard(
                          guide: list[i],
                          liked: widget.controller.isGuideFavorite(list[i].id),
                          onToggleLike: () =>
                              widget.controller.toggleGuideFavorite(list[i].id),
                          onViewProfile: () =>
                              widget.controller.openGuide(list[i]),
                        ),
                        if (i < list.length - 1) const SizedBox(height: 14),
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

class _GuideListCard extends StatelessWidget {
  const _GuideListCard({
    required this.guide,
    required this.liked,
    required this.onToggleLike,
    required this.onViewProfile,
  });

  final LocalGuide guide;
  final bool liked;
  final VoidCallback onToggleLike;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GuideAvatar(
                initials: guide.initials,
                palette: guide.palette,
                size: 64,
                borderRadius: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            guide.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.heading(16),
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.verified_user_outlined,
                          size: 16,
                          color: AppColors.teal600,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    RatingBadge(value: guide.rating, reviews: guide.reviews),
                    const SizedBox(height: 5),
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
                            'Cantilan, Surigao del Sur · ${guide.yearsExperience} yrs experience',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(10, color: AppColors.muted),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              GuideIconSquareButton(
                icon: liked
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                size: 34,
                iconColor: liked ? AppColors.coral : AppColors.muted,
                onTap: onToggleLike,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.teal50,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.language_rounded,
                      size: 13,
                      color: AppColors.teal800,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      guide.languages,
                      style: AppText.body(
                        9.5,
                        color: AppColors.teal800,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.teal50,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  guide.specialty,
                  style: AppText.body(
                    9.5,
                    color: AppColors.teal800,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.line, height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'STARTING FROM',
                    style: AppText.eyebrow(size: 8, color: AppColors.muted),
                  ),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      text: formatPeso(guide.startingPrice),
                      style: AppText.heading(16),
                      children: [
                        TextSpan(
                          text: '/tour',
                          style: AppText.body(10.5, color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              GuideButton(
                minHeight: 40,
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                onPressed: onViewProfile,
                child: Text(
                  'View Profile',
                  style: AppText.body(
                    12,
                    color: AppColors.white,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GuideProfileScreen extends StatelessWidget {
  const GuideProfileScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  Widget build(BuildContext context) {
    final g = controller.selectedGuide;
    final selectedTour = controller.selectedTour;
    final liked = controller.isGuideFavorite(g.id);
    final topPad = MediaQuery.paddingOf(context).top;

    return GuideScreenShell(
      current: AppScreen.guide,
      onNavigate: controller.go,
      topSafeArea: false,
      stickyFooter: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'STARTING FROM',
                style: AppText.eyebrow(size: 8, color: AppColors.muted),
              ),
              const SizedBox(height: 2),
              Text.rich(
                TextSpan(
                  text: formatPeso(selectedTour.price),
                  style: AppText.heading(16),
                  children: [
                    TextSpan(
                      text: ' / tour',
                      style: AppText.body(10.5, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 15),
          Expanded(
            child: GuideButton(
              expand: true,
              onPressed: () => controller.go(AppScreen.booking),
              child: const Text('Book This Guide'),
            ),
          ),
        ],
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 150 + topPad,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF0C6971), Color(0xFF073C43)],
                      ),
                    ),
                    child: CustomPaint(painter: _CoverPatternPainter()),
                  ),
                ),
                Positioned(
                  top: 14 + topPad,
                  left: 18,
                  child: GlassIconButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => controller.goBack(AppScreen.guides),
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
                    onTap: () => controller.toggleGuideFavorite(g.id),
                  ),
                ),
              ],
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -18),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Transform.translate(
                    offset: const Offset(0, -34),
                    child: GuideAvatar(
                      initials: g.initials,
                      palette: g.palette,
                      size: 86,
                      borderRadius: 27,
                      fontSize: 22,
                      showOuterWhiteBorder: true,
                      showVerifiedCheck: true,
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                g.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.heading(25),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.verified_user_outlined,
                              size: 19,
                              color: AppColors.teal600,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: AppColors.muted,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                'Cantilan, Surigao del Sur',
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
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _StatColumn(
                            value: g.rating,
                            label: '${g.reviews} reviews',
                            showRightBorder: true,
                          ),
                        ),
                        Expanded(
                          child: _StatColumn(
                            value: '${g.yearsExperience}+',
                            label: 'Years experience',
                            showRightBorder: true,
                          ),
                        ),
                        Expanded(
                          child: _StatColumn(
                            value: '${g.toursHosted}',
                            label: 'Tours hosted',
                            showRightBorder: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('About ${g.firstName}', style: AppText.heading(17)),
                  const SizedBox(height: 8),
                  Text(
                    g.about,
                    style: AppText.body(13, color: AppColors.muted, height: 1.6),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  Text('Languages & specialties', style: AppText.heading(17)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: g.pills.map((pill) {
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
                          pill,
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
                  SectionTitleRow(
                    title: 'Available Tours',
                    actionLabel: 'See all',
                    horizontalPadding: 0,
                    onAction: () => controller.go(AppScreen.booking),
                  ),
                  const SizedBox(height: 12),
                  for (final tour in g.availableTours) ...[
                    _TourOptionCard(
                      tour: tour,
                      selected: selectedTour.id == tour.id,
                      onTap: () => controller.selectTour(tour),
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 10),
                  const Divider(color: AppColors.line, height: 1),
                  const SizedBox(height: 18),
                  SectionTitleRow(
                    title: 'Traveler Reviews',
                    actionLabel: 'View all',
                    horizontalPadding: 0,
                    onAction: () {},
                  ),
                  const SizedBox(height: 11),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GuideAvatar(
                              initials: g.reviewInitials,
                              palette: g.reviewPalette,
                              size: 38,
                              borderRadius: 12,
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    g.reviewAuthor,
                                    style: AppText.body(
                                      12,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                  RatingBadge(
                                    value: g.reviewRating,
                                    fontSize: 10.5,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              g.reviewTimeAgo,
                              style: AppText.body(10, color: AppColors.muted),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          g.reviewQuote,
                          style: AppText.body(
                            11.5,
                            color: AppColors.muted,
                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  GuideButton(
                    expand: true,
                    variant: GuideButtonVariant.secondary,
                    onPressed: () => controller.go(AppScreen.guideChat),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          'Chat with Guide',
                          style: AppText.body(14, weight: FontWeight.w700),
                        ),
                      ],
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

class _CoverPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF89CCC2).withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(Offset(size.width * 0.15, size.height * 0.25), 28, paint);
    canvas.drawCircle(Offset(size.width * 0.80, size.height * 0.72), 52, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.value,
    required this.label,
    required this.showRightBorder,
  });

  final String value;
  final String label;
  final bool showRightBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: showRightBorder
            ? const Border(right: BorderSide(color: AppColors.line))
            : null,
      ),
      child: Column(
        children: [
          Text(value, style: AppText.heading(16.5)),
          const SizedBox(height: 2),
          Text(label, style: AppText.body(9.5, color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _TourOptionCard extends StatelessWidget {
  const _TourOptionCard({
    required this.tour,
    required this.selected,
    required this.onTap,
  });

  final GuideTour tour;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? AppColors.teal50 : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.teal600 : AppColors.line,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            GuideNetworkImage(
              url: tour.image,
              width: 100,
              height: 96,
              borderRadius: BorderRadius.circular(11),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tour.durationLabel, style: AppText.eyebrow(size: 8)),
                  const SizedBox(height: 4),
                  Text(tour.title, style: AppText.heading(13.5)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      RatingBadge(value: tour.rating, fontSize: 10),
                      Expanded(
                        child: Text(
                          ' · Up to ${tour.maxGuests} guests',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(10, color: AppColors.muted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      text: formatPeso(tour.price),
                      style: AppText.heading(13.5),
                      children: [
                        TextSpan(
                          text: ' / group',
                          style: AppText.body(10, color: AppColors.muted),
                        ),
                      ],
                    ),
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

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _guests = 2;
  String _selectedDate = 'Jun 18';
  String _selectedTime = '8:00 AM';
  final _notesController = TextEditingController();

  static const _dateOptions = [
    (key: 'Jun 17', month: 'JUN', day: '17', dow: 'TUE'),
    (key: 'Jun 18', month: 'JUN', day: '18', dow: 'WED'),
    (key: 'Jun 19', month: 'JUN', day: '19', dow: 'THU'),
    (key: 'Jun 20', month: 'JUN', day: '20', dow: 'FRI'),
  ];

  static const _timeOptions = ['8:00 AM', '9:30 AM', '1:00 PM'];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final guide = widget.controller.selectedGuide;
    final tour = widget.controller.selectedTour;
    final tourPrice = tour.price;
    final serviceFee = (tourPrice * 0.10).round();
    final total = tourPrice + serviceFee;

    return GuideScreenShell(
      current: AppScreen.booking,
      onNavigate: widget.controller.go,
      stickyFooter: GuideButton(
        expand: true,
        onPressed: () {
          widget.controller.confirmBooking(
            shortDate: _selectedDate,
            time: _selectedTime,
            guests: _guests,
            specialRequests: _notesController.text,
          );
        },
        child: Text('Confirm Booking · ${formatPeso(total)}'),
      ),
      child: Column(
        children: [
          GuideTopBar(
            title: 'Book Your Local Guide',
            onBack: () => widget.controller.goBack(AppScreen.guide),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.teal700,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.line,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.line,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.teal50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      GuideAvatar(
                        initials: guide.initials,
                        palette: guide.palette,
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'YOUR CANTILAN GUIDE',
                              style: AppText.eyebrow(size: 8),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    guide.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppText.body(
                                      13,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.verified_user_outlined,
                                  size: 14,
                                  color: AppColors.teal600,
                                ),
                              ],
                            ),
                            RatingBadge(
                              value: guide.rating,
                              reviews: guide.reviews,
                              fontSize: 10.5,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Row(
                    children: [
                      GuideNetworkImage(
                        url: tour.image,
                        width: 90,
                        height: 75,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SELECTED EXPERIENCE',
                              style: AppText.eyebrow(size: 8),
                            ),
                            const SizedBox(height: 4),
                            Text(tour.title, style: AppText.heading(14)),
                            const SizedBox(height: 5),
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
                                    tour.location,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppText.body(
                                      10.5,
                                      color: AppColors.muted,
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
                ),
                const SizedBox(height: 20),
                const Divider(color: AppColors.line, height: 1),
                const SizedBox(height: 16),
                Text('Choose a date', style: AppText.heading(15.5)),
                const SizedBox(height: 11),
                Row(
                  children: [
                    for (var i = 0; i < _dateOptions.length; i++) ...[
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(
                            () => _selectedDate = _dateOptions[i].key,
                          ),
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: _selectedDate == _dateOptions[i].key
                                  ? AppColors.teal800
                                  : AppColors.white,
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: _selectedDate == _dateOptions[i].key
                                    ? AppColors.teal800
                                    : AppColors.line,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _dateOptions[i].month,
                                  style: AppText.body(
                                    9,
                                    color: _selectedDate == _dateOptions[i].key
                                        ? AppColors.white.withValues(alpha: 0.78)
                                        : AppColors.muted,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  _dateOptions[i].day,
                                  style: AppText.heading(
                                    17,
                                    color: _selectedDate == _dateOptions[i].key
                                        ? AppColors.white
                                        : AppColors.ink,
                                  ),
                                ),
                                Text(
                                  _dateOptions[i].dow,
                                  style: AppText.body(
                                    8.5,
                                    color: _selectedDate == _dateOptions[i].key
                                        ? AppColors.white.withValues(alpha: 0.78)
                                        : AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (i < _dateOptions.length - 1) const SizedBox(width: 7),
                    ],
                  ],
                ),
                const SizedBox(height: 18),
                const Divider(color: AppColors.line, height: 1),
                const SizedBox(height: 16),
                Text('Select a time', style: AppText.heading(15.5)),
                const SizedBox(height: 11),
                Row(
                  children: [
                    for (var i = 0; i < _timeOptions.length; i++) ...[
                      Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _selectedTime = _timeOptions[i]),
                          child: Container(
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedTime == _timeOptions[i]
                                  ? AppColors.teal800
                                  : AppColors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _selectedTime == _timeOptions[i]
                                    ? AppColors.teal800
                                    : AppColors.line,
                              ),
                            ),
                            child: Text(
                              _timeOptions[i],
                              style: AppText.body(
                                11.5,
                                color: _selectedTime == _timeOptions[i]
                                    ? AppColors.white
                                    : AppColors.ink,
                                weight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (i < _timeOptions.length - 1) const SizedBox(width: 7),
                    ],
                  ],
                ),
                const SizedBox(height: 18),
                const Divider(color: AppColors.line, height: 1),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Number of guests', style: AppText.heading(15.5)),
                        const SizedBox(height: 3),
                        Text(
                          'Maximum of ${tour.maxGuests} guests',
                          style: AppText.body(11, color: AppColors.muted),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        GuideIconSquareButton(
                          icon: Icons.remove_rounded,
                          size: 34,
                          onTap: () => setState(
                            () => _guests = (_guests - 1).clamp(1, tour.maxGuests),
                          ),
                        ),
                        SizedBox(
                          width: 38,
                          child: Text(
                            '$_guests',
                            textAlign: TextAlign.center,
                            style: AppText.heading(16),
                          ),
                        ),
                        GuideIconSquareButton(
                          icon: Icons.add_rounded,
                          size: 34,
                          onTap: () => setState(
                            () => _guests = (_guests + 1).clamp(1, tour.maxGuests),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Divider(color: AppColors.line, height: 1),
                const SizedBox(height: 16),
                Text.rich(
                  TextSpan(
                    text: 'Special requests ',
                    style: AppText.heading(15.5),
                    children: [
                      TextSpan(
                        text: '(optional)',
                        style: AppText.body(11, color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  height: 88,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: TextField(
                    controller: _notesController,
                    maxLines: 3,
                    style: AppText.body(12.5),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText:
                          'Dietary needs, accessibility requests, or anything ${guide.firstName} should know...',
                      hintStyle:
                          AppText.body(11.5, color: AppColors.placeholder),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Price summary', style: AppText.heading(15.5)),
                      const SizedBox(height: 12),
                      _PriceRow(
                        label: 'Tour price',
                        value: formatPeso(tourPrice),
                      ),
                      const SizedBox(height: 8),
                      _PriceRow(
                        label: 'Service fee',
                        value: formatPeso(serviceFee),
                      ),
                      const SizedBox(height: 12),
                      const DashedDivider(),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: AppText.body(14, weight: FontWeight.w700),
                          ),
                          Text(
                            formatPeso(total),
                            style: AppText.heading(
                              18,
                              color: AppColors.teal800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Text(
                          'No payment is charged in this prototype.',
                          style: AppText.body(10, color: AppColors.muted),
                        ),
                      ),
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

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppText.body(12, color: AppColors.muted)),
        Text(value, style: AppText.body(12, weight: FontWeight.w700)),
      ],
    );
  }
}

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  Widget build(BuildContext context) {
    final b = controller.latestBooking;
    return GuideScreenShell(
      current: AppScreen.confirmed,
      onNavigate: controller.go,
      backgroundGradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: [0.0, 0.45],
        colors: [AppColors.teal50, AppColors.white],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 38,
            left: 48,
            child: Transform.rotate(
              angle: 0.44,
              child: _ConfettiPill(color: AppColors.sand),
            ),
          ),
          Positioned(
            top: 84,
            right: 40,
            child: Transform.rotate(
              angle: -0.6,
              child: _ConfettiPill(color: AppColors.teal600),
            ),
          ),
          Positioned(
            top: 150,
            left: 24,
            child: Transform.rotate(
              angle: 0.44,
              child: _ConfettiPill(color: AppColors.gold),
            ),
          ),
          Positioned(
            top: 195,
            right: 22,
            child: Transform.rotate(
              angle: 0.44,
              child: _ConfettiPill(color: AppColors.coral),
            ),
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 42, 20, 30),
            children: [
              Center(
                child: Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    color: AppColors.teal600.withValues(alpha: 0.11),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: AppColors.teal600,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.teal600.withValues(alpha: 0.28),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 36,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'YOU’RE ALL SET',
                textAlign: TextAlign.center,
                style: AppText.eyebrow(size: 10),
              ),
              const SizedBox(height: 6),
              Text(
                'Booking Confirmed!',
                textAlign: TextAlign.center,
                style: AppText.heading(26),
              ),
              const SizedBox(height: 8),
              Text(
                'Your Cantilan adventure with ${b.guide.firstName} is officially on the calendar.',
                textAlign: TextAlign.center,
                style: AppText.body(12.5, color: AppColors.muted, height: 1.5),
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppColors.line),
                  boxShadow: AppShadows.card,
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    SizedBox(
                      height: 132,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          GuideNetworkImage(url: b.image),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  const Color(0xFF052E34).withValues(alpha: 0.78),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 15,
                            right: 15,
                            bottom: 12,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  b.locationEyebrow,
                                  style: AppText.eyebrow(
                                    size: 8,
                                    color: AppColors.white.withValues(alpha: 0.9),
                                  ),
                                ),
                                Text(
                                  b.shortHeadline,
                                  style: AppText.heading(
                                    19,
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 13,
                      ),
                      child: Row(
                        children: [
                          GuideAvatar(
                            initials: b.guide.initials,
                            palette: b.guide.palette,
                            size: 42,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'YOUR GUIDE',
                                  style: AppText.eyebrow(
                                    size: 8,
                                    color: AppColors.muted,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        b.guide.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppText.body(
                                          12.5,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.verified_user_outlined,
                                      size: 14,
                                      color: AppColors.teal600,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          RatingBadge(value: b.guide.rating),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: DashedDivider(),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _TicketField(
                                  label: 'DATE',
                                  value: '${b.shortDate}, 2026',
                                ),
                              ),
                              Expanded(
                                child: _TicketField(
                                  label: 'TIME',
                                  value: b.time,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: _TicketField(
                                  label: 'GUESTS',
                                  value:
                                      '${b.guests} ${b.guests == 1 ? 'traveler' : 'travelers'}',
                                ),
                              ),
                              Expanded(
                                child: _TicketField(
                                  label: 'REFERENCE',
                                  value: b.reference,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              GuideButton(
                expand: true,
                onPressed: () => controller.go(AppScreen.bookings),
                child: const Text('View Booking'),
              ),
              const SizedBox(height: 9),
              GuideButton(
                expand: true,
                variant: GuideButtonVariant.secondary,
                onPressed: () => controller.go(AppScreen.guideChat),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Chat with Guide',
                      style: AppText.body(14, weight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () =>
                    controller.go(AppScreen.home, clearHistory: true),
                child: Text(
                  'Back to Home',
                  style: AppText.body(
                    13,
                    color: AppColors.teal800,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConfettiPill extends StatelessWidget {
  const _ConfettiPill({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 14,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _TicketField extends StatelessWidget {
  const _TicketField({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.eyebrow(size: 8, color: AppColors.muted)),
        const SizedBox(height: 3),
        Text(value, style: AppText.body(12.5, weight: FontWeight.w700)),
      ],
    );
  }
}

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  String _tab = 'Upcoming';
  static const _tabs = ['Upcoming', 'Completed', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    final upcoming = widget.controller.upcomingBookings;
    final completed = widget.controller.completedBookings;
    final cancelled = widget.controller.cancelledBookings;

    return GuideScreenShell(
      current: AppScreen.bookings,
      onNavigate: widget.controller.go,
      showBottomNav: true,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YOUR ADVENTURES', style: AppText.eyebrow(size: 10)),
                const SizedBox(height: 4),
                Text('My Bookings', style: AppText.heading(29)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.line)),
            ),
            child: Row(
              children: _tabs.map((tab) {
                final active = _tab == tab;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tab = tab),
                    child: Container(
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: active
                                ? AppColors.teal800
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        tab,
                        style: AppText.body(
                          12,
                          color: active ? AppColors.teal800 : AppColors.muted,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 17, 20, 0),
            child: _tab == 'Upcoming'
                ? Column(
                    children: [
                      for (final b in upcoming) ...[
                        _UpcomingBookingCard(
                          booking: b,
                          onViewDetails: () =>
                              widget.controller.viewBookingDetail(b),
                        ),
                        const SizedBox(height: 14),
                      ],
                      Container(
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          color: AppColors.teal50,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.auto_awesome_rounded,
                              size: 20,
                              color: AppColors.teal900,
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'A little travel tip',
                                    style: AppText.body(
                                      11.5,
                                      color: AppColors.teal900,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Message Mara before your tour to confirm tide conditions and the Cantilan boat meetup point.',
                                    style: AppText.body(
                                      10.5,
                                      color: AppColors.teal900,
                                      height: 1.45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : _tab == 'Completed'
                    ? Column(
                        children: [
                          for (final b in completed)
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(21),
                                border: Border.all(color: AppColors.line),
                                boxShadow: AppShadows.soft,
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      GuideNetworkImage(
                                        url: b.image,
                                        width: double.infinity,
                                        height: 130,
                                      ),
                                      Positioned(
                                        top: 11,
                                        right: 11,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 9,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.white
                                                .withValues(alpha: 0.92),
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                          child: Text(
                                            'COMPLETED',
                                            style: AppText.eyebrow(
                                              size: 8,
                                              color: AppColors.muted,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          b.fullDate,
                                          style: AppText.eyebrow(size: 9),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          b.tourTitle,
                                          style: AppText.heading(17),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'with ${b.guide.name} · ${formatPeso(b.totalPrice)}',
                                          style: AppText.body(
                                            11.5,
                                            color: AppColors.muted,
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        GuideButton(
                                          expand: true,
                                          minHeight: 42,
                                          variant: GuideButtonVariant.secondary,
                                          onPressed: () {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Thanks for rating ${b.guide.name}!',
                                                ),
                                              ),
                                            );
                                          },
                                          child: const Text('Leave a Review'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      )
                    : cancelled.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 72,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: AppColors.teal50,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Icon(
                                    Icons.calendar_today_outlined,
                                    size: 28,
                                    color: AppColors.teal800,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  'No cancelled bookings',
                                  style: AppText.heading(17),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Your travel plans are looking good.',
                                  style: AppText.body(
                                    12,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _UpcomingBookingCard extends StatelessWidget {
  const _UpcomingBookingCard({
    required this.booking,
    required this.onViewDetails,
  });

  final BookingRecord booking;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              GuideNetworkImage(
                url: booking.image,
                width: double.infinity,
                height: 150,
              ),
              Positioned(
                top: 11,
                right: 11,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.confirmedBg,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    'CONFIRMED',
                    style: AppText.eyebrow(size: 8, color: AppColors.teal900),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${booking.fullDate} · ${booking.time}',
                  style: AppText.eyebrow(size: 9),
                ),
                const SizedBox(height: 5),
                Text(booking.tourTitle, style: AppText.heading(17)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        booking.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.body(11, color: AppColors.muted),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: const BoxDecoration(
                    border: Border.symmetric(
                      horizontal: BorderSide(color: AppColors.line),
                    ),
                  ),
                  child: Row(
                    children: [
                      GuideAvatar(
                        initials: booking.guide.initials,
                        palette: booking.guide.palette,
                        size: 35,
                        borderRadius: 11,
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: 'with ',
                            style: AppText.body(11, color: AppColors.muted),
                            children: [
                              TextSpan(
                                text: booking.guide.name,
                                style: AppText.body(
                                  11,
                                  color: AppColors.ink,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        formatPeso(booking.totalPrice),
                        style: AppText.heading(13.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                GuideButton(
                  expand: true,
                  minHeight: 42,
                  variant: GuideButtonVariant.secondary,
                  onPressed: onViewDetails,
                  child: const Text('View Details'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
