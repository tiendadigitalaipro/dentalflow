import 'package:flutter/material.dart';

/// Identidad "clínica dental": violeta clínico con acento menta fresco —
/// distinta de BarberFlow (dorado), ZYNC (cian), Mercado Logic Pro
/// (terracota), Nail Studio Pro (fucsia), Frutería Pro (naranja/verde),
/// Bodega Pro (índigo/lima), FarmaCaja (teal/coral) y FerroStock
/// (acero/ámbar).
class AppColors {
  static const violet = Color(0xFF8B5CF6);
  static const violetDim = Color(0xFF6D3FD1);
  static const mint = Color(0xFF34D399);
  static const mintDim = Color(0xFF22A87A);
  static const background = Color(0xFF130F1E);
  static const surface = Color(0xFF1A1428);
  static const surfaceLight = Color(0xFF241C38);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.violet,
        secondary: AppColors.mint,
        surface: AppColors.surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.violet,
        elevation: 0,
        centerTitle: false,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.surface,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.violet,
        foregroundColor: Colors.white,
      ),
      fontFamily: 'Roboto',
    );
  }
}
