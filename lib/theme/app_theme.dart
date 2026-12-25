import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────
//  Brand Palette
// ─────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Primary
  static const Color iceBlueBg     = Color(0xFFE3F2FD); // scaffold bg
  static const Color slateBlue     = Color(0xFF2C3E50); // headers / primary
  static const Color slateBlueMid  = Color(0xFF34495E); // secondary text
  static const Color slateBlueLight= Color(0xFF4A6FA5); // accent / links

  // Surface & Card
  static const Color cardWhite     = Color(0xFFFFFFFF);
  static const Color cardFrost     = Color(0xFFF0F7FF);
  static const Color divider       = Color(0xFFCFE2FF);

  // Semantic
  static const Color success       = Color(0xFF27AE60);
  static const Color warning       = Color(0xFFF39C12);
  static const Color error         = Color(0xFFE74C3C);
  static const Color info          = Color(0xFF2980B9);

  // Sidebar
  static const Color sidebarBg     = Color(0xFF1E2D3D);
  static const Color sidebarActive = Color(0xFF4A6FA5);
  static const Color sidebarHover  = Color(0xFF2C3E50);
  static const Color sidebarText   = Color(0xFFB0C4DE);
  static const Color sidebarIcon   = Color(0xFF7FA3C4);

  // Chart palette
  static const List<Color> chartPalette = [
    Color(0xFF4A6FA5),
    Color(0xFF27AE60),
    Color(0xFFF39C12),
    Color(0xFFE74C3C),
    Color(0xFF8E44AD),
    Color(0xFF16A085),
  ];
}

// ─────────────────────────────────────────────
//  Theme Builder
// ─────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static TextTheme _buildTextTheme(TextTheme base) {
    // Prefer Lexend (loaded locally); falls back to Google Fonts
    TextTheme lexend;
    try {
      lexend = GoogleFonts.lexendTextTheme(base);
    } catch (_) {
      lexend = base;
    }
    return lexend.copyWith(
      displayLarge: lexend.displayLarge?.copyWith(
        fontSize: 32, fontWeight: FontWeight.w700,
        color: AppColors.slateBlue, letterSpacing: -0.5,
      ),
      displayMedium: lexend.displayMedium?.copyWith(
        fontSize: 26, fontWeight: FontWeight.w700,
        color: AppColors.slateBlue, letterSpacing: -0.3,
      ),
      displaySmall: lexend.displaySmall?.copyWith(
        fontSize: 22, fontWeight: FontWeight.w600,
        color: AppColors.slateBlue,
      ),
      headlineLarge: lexend.headlineLarge?.copyWith(
        fontSize: 20, fontWeight: FontWeight.w600,
        color: AppColors.slateBlue,
      ),
      headlineMedium: lexend.headlineMedium?.copyWith(
        fontSize: 18, fontWeight: FontWeight.w600,
        color: AppColors.slateBlue,
      ),
      headlineSmall: lexend.headlineSmall?.copyWith(
        fontSize: 16, fontWeight: FontWeight.w600,
        color: AppColors.slateBlueMid,
      ),
      titleLarge: lexend.titleLarge?.copyWith(
        fontSize: 15, fontWeight: FontWeight.w600,
        color: AppColors.slateBlue,
      ),
      titleMedium: lexend.titleMedium?.copyWith(
        fontSize: 14, fontWeight: FontWeight.w500,
        color: AppColors.slateBlueMid,
      ),
      titleSmall: lexend.titleSmall?.copyWith(
        fontSize: 13, fontWeight: FontWeight.w500,
        color: AppColors.slateBlueMid,
      ),
      bodyLarge: lexend.bodyLarge?.copyWith(
        fontSize: 15, fontWeight: FontWeight.w400,
        color: AppColors.slateBlueMid,
      ),
      bodyMedium: lexend.bodyMedium?.copyWith(
        fontSize: 14, fontWeight: FontWeight.w400,
        color: AppColors.slateBlueMid,
      ),
      bodySmall: lexend.bodySmall?.copyWith(
        fontSize: 12, fontWeight: FontWeight.w400,
        color: AppColors.slateBlueMid.withOpacity(0.75),
      ),
      labelLarge: lexend.labelLarge?.copyWith(
        fontSize: 13, fontWeight: FontWeight.w600,
        color: AppColors.slateBlue, letterSpacing: 0.3,
      ),
      labelSmall: lexend.labelSmall?.copyWith(
        fontSize: 11, fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
    );
  }

  static ThemeData light() {
    const ColorScheme scheme = ColorScheme(
      brightness: Brightness.light,
      primary:          AppColors.slateBlue,
      onPrimary:        Colors.white,
      primaryContainer: AppColors.slateBlueLight,
      onPrimaryContainer: Colors.white,
      secondary:        AppColors.slateBlueLight,
      onSecondary:      Colors.white,
      secondaryContainer: AppColors.divider,
      onSecondaryContainer: AppColors.slateBlue,
      tertiary:         AppColors.success,
      onTertiary:       Colors.white,
      tertiaryContainer: Color(0xFFD4F5E4),
      onTertiaryContainer: Color(0xFF1A6B3C),
      error:            AppColors.error,
      onError:          Colors.white,
      errorContainer:   Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF8B1A1A),
      surface:          AppColors.cardWhite,
      onSurface:        AppColors.slateBlue,
      surfaceContainerHighest: AppColors.iceBlueBg,
      outline:          AppColors.divider,
      outlineVariant:   Color(0xFFDDE8F5),
      shadow:           Color(0x1A2C3E50),
      scrim:            Color(0x332C3E50),
      inverseSurface:   AppColors.slateBlue,
      onInverseSurface: Colors.white,
      inversePrimary:   AppColors.slateBlueLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.iceBlueBg,
      textTheme: _buildTextTheme(ThemeData.light().textTheme),

      // ── AppBar ──
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.slateBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Lexend',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          letterSpacing: -0.2,
        ),
        iconTheme: IconThemeData(color: Colors.white),
        actionsIconTheme: IconThemeData(color: Colors.white),
        surfaceTintColor: Colors.transparent,
      ),

      // ── Cards ──
      cardTheme: CardThemeData(
        color: AppColors.cardWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.divider, width: 1),
        ),
        margin: const EdgeInsets.all(0),
        clipBehavior: Clip.antiAlias,
        shadowColor: AppColors.slateBlue.withOpacity(0.08),
      ),

      // ── Elevated Button ──
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.slateBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(
            fontFamily: 'Lexend',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ── Outlined Button ──
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.slateBlue,
          side: const BorderSide(color: AppColors.slateBlue, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(
            fontFamily: 'Lexend',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ── Text Button ──
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.slateBlueLight,
          textStyle: const TextStyle(
            fontFamily: 'Lexend',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // ── Input / TextField ──
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardFrost,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.slateBlue, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        labelStyle: const TextStyle(color: AppColors.slateBlueMid),
        hintStyle: TextStyle(color: AppColors.slateBlueMid.withOpacity(0.5)),
      ),

      // ── Chip ──
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.divider,
        selectedColor: AppColors.slateBlue,
        labelStyle: const TextStyle(
          fontFamily: 'Lexend', fontSize: 12, fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      // ── DataTable ──
      dataTableTheme: DataTableThemeData(
        headingRowColor: WidgetStateProperty.all(AppColors.iceBlueBg),
        headingTextStyle: const TextStyle(
          fontFamily: 'Lexend',
          fontWeight: FontWeight.w600,
          fontSize: 13,
          color: AppColors.slateBlue,
        ),
        dataTextStyle: const TextStyle(
          fontFamily: 'Lexend',
          fontSize: 13,
          color: AppColors.slateBlueMid,
        ),
        dividerThickness: 1,
        dataRowColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.hovered)) {
            return AppColors.iceBlueBg;
          }
          return Colors.white;
        }),
        dataRowMinHeight: 52,
        dataRowMaxHeight: 64,
      ),

      // ── Divider ──
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 0,
      ),

      // ── Floating Action Button ──
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.slateBlue,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),

      // ── Navigation Rail ──
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: AppColors.sidebarBg,
        selectedIconTheme: IconThemeData(color: Colors.white, size: 22),
        unselectedIconTheme: IconThemeData(color: AppColors.sidebarIcon, size: 22),
        selectedLabelTextStyle: TextStyle(
          fontFamily: 'Lexend', fontSize: 12, fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontFamily: 'Lexend', fontSize: 12, color: AppColors.sidebarText,
        ),
        indicatorColor: AppColors.sidebarActive,
        elevation: 0,
      ),

      // ── Dialog ──
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 4,
        titleTextStyle: const TextStyle(
          fontFamily: 'Lexend',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.slateBlue,
        ),
      ),

      // ── SnackBar ──
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.slateBlue,
        contentTextStyle: const TextStyle(
          fontFamily: 'Lexend', color: Colors.white, fontSize: 14,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),

      // ── Progress Indicator ──
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.slateBlue,
        linearTrackColor: AppColors.divider,
        circularTrackColor: AppColors.divider,
      ),

      // ── Switch ──
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? Colors.white : AppColors.slateBlueMid),
        trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? AppColors.slateBlue : AppColors.divider),
      ),

      // ── Badge ──
      badgeTheme: const BadgeThemeData(
        backgroundColor: AppColors.error,
        textColor: Colors.white,
        textStyle: TextStyle(fontFamily: 'Lexend', fontSize: 10, fontWeight: FontWeight.w600),
      ),
    );
  }
}
