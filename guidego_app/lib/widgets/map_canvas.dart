import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class StylizedMapPin {
  const StylizedMapPin({
    required this.xFraction,
    required this.yFraction,
    required this.icon,
    required this.color,
    this.onTap,
    this.selected = false,
    this.semanticLabel,
  });

  final double xFraction;
  final double yFraction;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final bool selected;
  final String? semanticLabel;
}

class StylizedCantilanMap extends StatelessWidget {
  const StylizedCantilanMap({
    super.key,
    this.pins = const [],
    this.showPlaceLabels = false,
    this.showUserDot = false,
    this.seaColor = AppColors.mapWaterSoft,
    this.landColor = AppColors.mapLandAlt,
    this.overlayChildren = const [],
  });

  final List<StylizedMapPin> pins;
  final bool showPlaceLabels;
  final bool showUserDot;
  final Color seaColor;
  final Color landColor;
  final List<Widget> overlayChildren;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        return ClipRect(
          child: Container(
            color: landColor,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _CantilanMapPainter(seaColor: seaColor),
                  ),
                ),
                if (showPlaceLabels) ...[
                  Positioned(
                    left: w * 0.22,
                    top: h * 0.47,
                    child: Text(
                      'CANTILAN TOWN',
                      style: AppText.eyebrow(
                        size: 9,
                        color: AppColors.ink.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                  Positioned(
                    right: w * 0.02,
                    top: h * 0.38,
                    child: Transform.rotate(
                      angle: math.pi / 2,
                      child: Text(
                        'PHILIPPINE SEA',
                        style: AppText.eyebrow(
                          size: 9,
                          color: AppColors.ink.withValues(alpha: 0.45),
                        ),
                      ),
                    ),
                  ),
                ],
                if (showUserDot)
                  Positioned(
                    left: w * 0.19,
                    top: h * 0.63,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: AppColors.userDotBlue,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.userDotBlue.withValues(alpha: 0.25),
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                for (final pin in pins)
                  Positioned(
                    left: (w * pin.xFraction) - 19,
                    top: (h * pin.yFraction) - 19,
                    child: Semantics(
                      button: pin.onTap != null,
                      label: pin.semanticLabel,
                      child: GestureDetector(
                        onTap: pin.onTap,
                        child: AnimatedScale(
                          scale: pin.selected ? 1.14 : 1.0,
                          duration: const Duration(milliseconds: 180),
                          child: Transform.rotate(
                            angle: -math.pi / 4,
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: pin.color,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(19),
                                  topRight: Radius.circular(19),
                                  bottomRight: Radius.circular(19),
                                  bottomLeft: Radius.circular(6),
                                ),
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 3.5,
                                ),
                                boxShadow: AppShadows.card,
                              ),
                              child: Transform.rotate(
                                angle: math.pi / 4,
                                child: Icon(
                                  pin.icon,
                                  size: 18,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ...overlayChildren,
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CantilanMapPainter extends CustomPainter {
  const _CantilanMapPainter({required this.seaColor});
  final Color seaColor;

  @override
  void paint(Canvas canvas, Size size) {
    // Sea curve on the right
    final seaPaint = Paint()..color = seaColor;
    final seaRect = Rect.fromLTWH(
      size.width * 0.62,
      -size.height * 0.08,
      size.width * 0.72,
      size.height * 1.16,
    );
    canvas.drawOval(seaRect, seaPaint);

    // Road 1
    _drawRoad(
      canvas,
      Offset(-size.width * 0.15, size.height * 0.20),
      Offset(size.width * 1.15, size.height * 0.65),
    );
    // Road 2
    _drawRoad(
      canvas,
      Offset(-size.width * 0.10, size.height * 0.78),
      Offset(size.width * 1.10, size.height * 0.25),
    );
  }

  void _drawRoad(Canvas canvas, Offset start, Offset end) {
    final borderPaint = Paint()
      ..color = AppColors.mapRoadBorder
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.round;
    final roadPaint = Paint()
      ..color = AppColors.white
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(start, end, borderPaint);
    canvas.drawLine(start, end, roadPaint);
  }

  @override
  bool shouldRepaint(covariant _CantilanMapPainter oldDelegate) =>
      oldDelegate.seaColor != seaColor;
}
