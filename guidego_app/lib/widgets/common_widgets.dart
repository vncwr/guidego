import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/guidego_models.dart';
import '../theme/app_theme.dart';

enum GuideButtonVariant { primary, secondary, ghost, dark, danger }

class GuideLogo extends StatelessWidget {
  const GuideLogo({
    super.key,
    this.light = false,
    this.large = false,
  });

  final bool light;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final markSize = large ? 72.0 : 38.0;
    final radius = large ? 24.0 : 13.0;
    final iconSize = large ? 40.0 : 22.0;
    final dotSize = large ? 8.0 : 5.0;

    final mark = Container(
      width: markSize,
      height: markSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: light ? null : AppColors.logoGradient,
        color: light ? AppColors.white.withValues(alpha: 0.18) : null,
        border: light
            ? Border.all(color: AppColors.white.withValues(alpha: 0.28))
            : null,
        boxShadow: light
            ? null
            : [
                BoxShadow(
                  color: AppColors.teal900.withValues(alpha: 0.24),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.location_on_outlined,
            color: AppColors.white,
            size: iconSize,
          ),
          Positioned(
            top: large ? 16 : 9,
            right: large ? 14 : 7,
            child: Container(
              width: dotSize,
              height: dotSize,
              decoration: const BoxDecoration(
                color: AppColors.gold,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );

    final label = Text(
      'GuideGo',
      style: AppText.heading(
        large ? 38 : 22,
        color: light ? AppColors.white : AppColors.teal950,
      ),
    );

    if (large) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          mark,
          const SizedBox(height: 14),
          label,
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 9),
        label,
      ],
    );
  }
}

class GuideButton extends StatelessWidget {
  const GuideButton({
    super.key,
    required this.child,
    this.onPressed,
    this.variant = GuideButtonVariant.primary,
    this.minHeight,
    this.padding,
    this.expand = false,
    this.borderRadius = 15,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final GuideButtonVariant variant;
  final double? minHeight;
  final EdgeInsetsGeometry? padding;
  final bool expand;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;
    final height = minHeight ?? (variant == GuideButtonVariant.dark ? 43 : 50);

    Color? backgroundColor;
    Gradient? gradient;
    Border? border;
    List<BoxShadow>? shadows;
    Color textColor;

    switch (variant) {
      case GuideButtonVariant.primary:
        gradient = AppColors.primaryGradient;
        shadows = disabled ? null : AppShadows.primaryButton;
        textColor = AppColors.white;
      case GuideButtonVariant.secondary:
        backgroundColor = AppColors.white;
        border = Border.all(color: AppColors.line);
        textColor = AppColors.ink;
      case GuideButtonVariant.ghost:
        backgroundColor = Colors.transparent;
        textColor = AppColors.teal800;
      case GuideButtonVariant.dark:
        backgroundColor = AppColors.white;
        textColor = AppColors.teal950;
      case GuideButtonVariant.danger:
        backgroundColor = AppColors.danger;
        textColor = AppColors.white;
    }

    return Opacity(
      opacity: disabled ? 0.42 : 1.0,
      child: Container(
        width: expand ? double.infinity : null,
        constraints: BoxConstraints(minHeight: height),
        decoration: BoxDecoration(
          color: backgroundColor,
          gradient: gradient,
          border: border,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: shadows,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(borderRadius),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(borderRadius),
            child: Padding(
              padding: padding ?? const EdgeInsets.symmetric(horizontal: 18),
              child: DefaultTextStyle(
                style: AppText.body(
                  14,
                  color: textColor,
                  weight: FontWeight.w700,
                ),
                child: IconTheme(
                  data: IconThemeData(color: textColor, size: 18),
                  child: Center(
                    widthFactor: expand ? null : 1,
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GuideNetworkImage extends StatelessWidget {
  const GuideNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    Widget img = Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) {
          return child;
        }
        return _placeholder();
      },
      errorBuilder: (context, error, stackTrace) => _placeholder(showIcon: true),
    );

    if (borderRadius != null) {
      img = ClipRRect(borderRadius: borderRadius!, child: img);
    }
    return img;
  }

  Widget _placeholder({bool showIcon = false}) {
    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.teal100, Color(0xFFB5DDD8)],
        ),
      ),
      alignment: Alignment.center,
      child: showIcon
          ? Icon(
              Icons.landscape_rounded,
              color: AppColors.teal800.withValues(alpha: 0.45),
              size: 32,
            )
          : null,
    );
  }
}

class GuideTopBar extends StatelessWidget {
  const GuideTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.action,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.95),
        border: const Border(
          bottom: BorderSide(color: AppColors.line),
        ),
      ),
      child: Row(
        children: [
          if (onBack != null)
            GuideIconSquareButton(
              icon: Icons.arrow_back_rounded,
              onTap: onBack!,
              semanticLabel: 'Go back',
            )
          else
            const SizedBox(width: 40),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.heading(17),
            ),
          ),
          action ?? const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class GuideIconSquareButton extends StatelessWidget {
  const GuideIconSquareButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.semanticLabel,
    this.size = 40,
    this.backgroundColor = AppColors.white,
    this.iconColor = AppColors.ink,
    this.borderColor = AppColors.line,
    this.showBorder = true,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? semanticLabel;
  final double size;
  final Color backgroundColor;
  final Color iconColor;
  final Color borderColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: showBorder ? Border.all(color: borderColor) : null,
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.white,
    this.semanticLabel,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Material(
            color: const Color(0xFF083136).withValues(alpha: 0.40),
            child: InkWell(
              onTap: onTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GuideSearchBar extends StatelessWidget {
  const GuideSearchBar({
    super.key,
    required this.placeholder,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.readOnly = false,
    this.onTap,
  });

  final String placeholder;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, size: 19, color: Color(0xFF859496)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              readOnly: readOnly,
              onTap: onTap,
              style: AppText.body(13, color: AppColors.ink),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: placeholder,
                hintStyle: AppText.body(12.5, color: AppColors.placeholder),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RatingBadge extends StatelessWidget {
  const RatingBadge({
    super.key,
    this.value = '4.9',
    this.reviews,
    this.fontSize = 11.5,
  });

  final String value;
  final int? reviews;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: fontSize + 3, color: AppColors.sand),
        const SizedBox(width: 3),
        Text(
          value,
          style: AppText.body(
            fontSize,
            color: AppColors.sand,
            weight: FontWeight.w800,
          ),
        ),
        if (reviews != null)
          Text(
            ' ($reviews)',
            style: AppText.body(
              fontSize,
              color: AppColors.muted,
              weight: FontWeight.w500,
            ),
          ),
      ],
    );
  }
}

class GuideAvatar extends StatelessWidget {
  const GuideAvatar({
    super.key,
    required this.initials,
    this.palette = AvatarPalette.coral,
    this.size = 44,
    this.borderRadius,
    this.fontSize,
    this.showOuterWhiteBorder = false,
    this.showVerifiedCheck = false,
    this.showOnlineDot = false,
  });

  final String initials;
  final AvatarPalette palette;
  final double size;
  final double? borderRadius;
  final double? fontSize;
  final bool showOuterWhiteBorder;
  final bool showVerifiedCheck;
  final bool showOnlineDot;

  LinearGradient get _gradient {
    switch (palette) {
      case AvatarPalette.coral:
        return AppColors.avatarCoral;
      case AvatarPalette.blue:
        return AppColors.avatarBlue;
      case AvatarPalette.gold:
        return AppColors.avatarGold;
    }
  }

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? (size * 0.33);
    final labelSize = fontSize ?? (size * 0.28);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: _gradient,
            borderRadius: BorderRadius.circular(radius),
            border: showOuterWhiteBorder
                ? Border.all(color: AppColors.white, width: 4)
                : Border.all(
                    color: AppColors.white.withValues(alpha: 0.35),
                    width: 2,
                  ),
            boxShadow: showOuterWhiteBorder ? AppShadows.card : null,
          ),
          alignment: Alignment.center,
          child: Text(
            initials,
            style: AppText.heading(
              labelSize,
              color: AppColors.white,
              weight: FontWeight.w800,
            ),
          ),
        ),
        if (showVerifiedCheck)
          Positioned(
            right: -3,
            bottom: 3,
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: AppColors.teal600,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 3),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 13,
                color: AppColors.white,
              ),
            ),
          ),
        if (showOnlineDot)
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: AppColors.onlineGreen,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}

class SectionTitleRow extends StatelessWidget {
  const SectionTitleRow({
    super.key,
    this.eyebrow,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.horizontalPadding = 20,
  });

  final String? eyebrow;
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (eyebrow != null) ...[
                  Text(eyebrow!, style: AppText.eyebrow(size: 9)),
                  const SizedBox(height: 3),
                ],
                Text(title, style: AppText.heading(19)),
              ],
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                actionLabel!,
                style: AppText.body(
                  12,
                  color: AppColors.teal800,
                  weight: FontWeight.w800,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class GuideBottomNav extends StatelessWidget {
  const GuideBottomNav({
    super.key,
    required this.current,
    required this.onSelect,
  });

  final AppScreen current;
  final ValueChanged<AppScreen> onSelect;

  static const _items = [
    (label: 'Home', icon: Icons.home_outlined, activeIcon: Icons.home_rounded, screen: AppScreen.home),
    (label: 'Explore', icon: Icons.explore_outlined, activeIcon: Icons.explore_rounded, screen: AppScreen.explore),
    (label: 'AI Chat', icon: Icons.auto_awesome_rounded, activeIcon: Icons.auto_awesome_rounded, screen: AppScreen.ai),
    (label: 'Bookings', icon: Icons.calendar_today_outlined, activeIcon: Icons.calendar_today_rounded, screen: AppScreen.bookings),
    (label: 'Profile', icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, screen: AppScreen.profile),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    return Container(
      height: 76 + bottomPad,
      padding: EdgeInsets.only(left: 8, right: 8, top: 6, bottom: 8 + bottomPad),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.96),
        border: const Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: List.generate(_items.length, (index) {
          final item = _items[index];
          final active = current == item.screen;
          final isCenterAi = index == 2;

          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onSelect(item.screen),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isCenterAi)
                    Transform.translate(
                      offset: const Offset(0, -14),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: AppColors.logoGradient,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: AppColors.white, width: 3.5),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.teal900.withValues(alpha: 0.28),
                              blurRadius: 14,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Icon(item.icon, color: AppColors.white, size: 21),
                      ),
                    )
                  else
                    Container(
                      width: 36,
                      height: 29,
                      decoration: BoxDecoration(
                        color: active ? AppColors.teal100 : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        active ? item.activeIcon : item.icon,
                        size: 21,
                        color: active
                            ? AppColors.teal800
                            : const Color(0xFF829092),
                      ),
                    ),
                  SizedBox(height: isCenterAi ? 0 : 3),
                  Transform.translate(
                    offset: Offset(0, isCenterAi ? -10 : 0),
                    child: Text(
                      item.label,
                      style: AppText.body(
                        10,
                        color: active
                            ? AppColors.teal800
                            : const Color(0xFF829092),
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class GuideScreenShell extends StatelessWidget {
  const GuideScreenShell({
    super.key,
    required this.child,
    required this.current,
    required this.onNavigate,
    this.showBottomNav = false,
    this.stickyFooter,
    this.backgroundColor = AppColors.white,
    this.backgroundGradient,
    this.topSafeArea = true,
  });

  final Widget child;
  final AppScreen current;
  final ValueChanged<AppScreen> onNavigate;
  final bool showBottomNav;
  final Widget? stickyFooter;
  final Color backgroundColor;
  final Gradient? backgroundGradient;
  final bool topSafeArea;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Container(
        decoration: BoxDecoration(
          color: backgroundGradient == null ? backgroundColor : null,
          gradient: backgroundGradient,
        ),
        child: SafeArea(
          top: topSafeArea,
          bottom: false,
          child: Column(
            children: [
              Expanded(child: child),
              if (stickyFooter != null)
                Container(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    12,
                    20,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.96),
                    border: const Border(top: BorderSide(color: AppColors.line)),
                  ),
                  child: stickyFooter!,
                ),
              if (showBottomNav)
                GuideBottomNav(current: current, onSelect: onNavigate),
            ],
          ),
        ),
      ),
    );
  }
}

class ExploreDestinationCard extends StatelessWidget {
  const ExploreDestinationCard({
    super.key,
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
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(21),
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
                  width: double.infinity,
                  height: 180,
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
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 14, 15, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          destination.name,
                          style: AppText.heading(17),
                        ),
                      ),
                      const SizedBox(width: 8),
                      RatingBadge(value: destination.rating),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.teal800,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text.rich(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          TextSpan(
                            text: destination.location,
                            style: AppText.body(
                              11,
                              color: AppColors.teal800,
                              weight: FontWeight.w600,
                            ),
                            children: [
                              TextSpan(
                                text: ' · ${destination.distance}',
                                style: AppText.body(11, color: AppColors.muted),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    destination.description,
                    style: AppText.body(12, color: AppColors.muted, height: 1.45),
                  ),
                  if (destination.activities.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: destination.activities.take(3).map((act) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.teal50,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Text(
                            act,
                            style: AppText.body(
                              9.5,
                              color: AppColors.teal800,
                              weight: FontWeight.w700,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GuideCompactRow extends StatelessWidget {
  const GuideCompactRow({
    super.key,
    required this.guide,
    required this.onView,
    this.showDivider = true,
  });

  final LocalGuide guide;
  final VoidCallback onView;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.line))
            : null,
      ),
      child: Row(
        children: [
          GuideAvatar(initials: guide.initials, palette: guide.palette),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        guide.name,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.body(
                          13.5,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 15,
                      color: AppColors.teal600,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    RatingBadge(value: guide.rating, fontSize: 10.5),
                    Text(
                      ' · ${guide.toursHosted} tours',
                      style: AppText.body(10.5, color: AppColors.muted),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  guide.languages,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(10, color: AppColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GuideButton(
            variant: GuideButtonVariant.secondary,
            minHeight: 34,
            borderRadius: 11,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: onView,
            child: Text(
              'View',
              style: AppText.body(11.5, weight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class DashedDivider extends StatelessWidget {
  const DashedDivider({super.key, this.color = AppColors.dashedDivider});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      width: double.infinity,
      child: CustomPaint(painter: _DashedLinePainter(color)),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dashWidth = 5.0;
    const dashSpace = 4.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashWidth, 0), paint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
