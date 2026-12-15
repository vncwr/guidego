import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const Color ink = Color(0xFF132E35);
  static const Color muted = Color(0xFF6F8185);
  static const Color teal950 = Color(0xFF073F46);
  static const Color teal900 = Color(0xFF07505A);
  static const Color teal800 = Color(0xFF0B6470);
  static const Color teal700 = Color(0xFF117781);
  static const Color teal600 = Color(0xFF168A91);
  static const Color teal100 = Color(0xFFDFF3F1);
  static const Color teal50 = Color(0xFFEFF9F7);
  static const Color blue50 = Color(0xFFF1F7F7);
  static const Color sand = Color(0xFFF3A963);
  static const Color gold = Color(0xFFF7C768);
  static const Color coral = Color(0xFFE87A62);
  static const Color white = Color(0xFFFFFFFF);
  static const Color line = Color(0xFFE4ECEB);
  static const Color surface = Color(0xFFF6F9F8);
  static const Color chatBg = Color(0xFFF5F9F8);
  static const Color mapLand = Color(0xFFDCEBDD);
  static const Color mapLandAlt = Color(0xFFDDECDA);
  static const Color mapWater = Color(0xFF8BD0D7);
  static const Color mapWaterSoft = Color(0xFFA8DADD);
  static const Color mapRoadBorder = Color(0xFFF3E8CD);
  static const Color mapActivityBlue = Color(0xFF397FBD);
  static const Color mapGuidePurple = Color(0xFF9B6AB0);
  static const Color userDotBlue = Color(0xFF3386CF);
  static const Color onlineGreen = Color(0xFF2FB685);
  static const Color confirmedBg = Color(0xFFD9F4E8);
  static const Color danger = Color(0xFFB84E4E);
  static const Color dangerBg = Color(0xFFFFF1F0);
  static const Color placeholder = Color(0xFF9AA8AA);
  static const Color dashedDivider = Color(0xFFCAD6D5);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal800, teal950],
  );

  static const LinearGradient logoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal600, teal950],
  );

  static const LinearGradient aiBannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF126F77), Color(0xFF06444D)],
  );

  static const LinearGradient avatarCoral = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE9A17F), Color(0xFFA95258)],
  );

  static const LinearGradient avatarBlue = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF66AABD), Color(0xFF305F86)],
  );

  static const LinearGradient avatarGold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE4BD75), Color(0xFFA37745)],
  );
}

class AppShadows {
  AppShadows._();

  static List<BoxShadow> get card => [
    BoxShadow(
      color: const Color(0xFF0C3F45).withValues(alpha: 0.10),
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> get soft => [
    BoxShadow(
      color: const Color(0xFF0F3E43).withValues(alpha: 0.08),
      blurRadius: 18,
      offset: const Offset(0, 5),
    ),
  ];

  static List<BoxShadow> get primaryButton => [
    BoxShadow(
      color: AppColors.teal900.withValues(alpha: 0.22),
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
  ];
}

class AppText {
  AppText._();

  static TextStyle heading(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w800,
    double? height,
  }) {
    return GoogleFonts.manrope(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: -0.035 * size,
      height: height,
    );
  }

  static TextStyle body(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.dmSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle eyebrow({
    double size = 10,
    Color color = AppColors.teal600,
  }) {
    return GoogleFonts.dmSans(
      fontSize: size,
      fontWeight: FontWeight.w800,
      letterSpacing: size * 0.14,
      color: color,
    );
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.teal800,
        primary: AppColors.teal800,
        secondary: AppColors.teal600,
        surface: AppColors.white,
        onSurface: AppColors.ink,
        error: AppColors.danger,
      ),
      scaffoldBackgroundColor: AppColors.white,
    );

    final dmSansFamily = GoogleFonts.dmSans().fontFamily;
    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: dmSansFamily,
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      dividerColor: AppColors.line,
      splashColor: AppColors.teal100.withValues(alpha: 0.45),
      highlightColor: AppColors.teal50.withValues(alpha: 0.6),
    );
  }
}
