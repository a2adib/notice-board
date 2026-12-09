import 'package:material_ui/material_ui.dart';

/// Assessment palette and semantic color tokens.
abstract final class AppColors {
  // Assessment core palette
  static const Color primary = Color(0xFF0891B2);
  static const Color lightBackground = Color(0xFFE6F6FA);
  static const Color primaryText = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light theme supporting surfaces
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubdued = Color(0xFFF3FAFC);
  static const Color lightSecondaryText = Color(0xFF47626E);
  static const Color lightOutline = Color(0xFFC7E6EE);

  // Dark theme counterparts
  static const Color darkPrimary = Color(0xFF22D3EE);
  static const Color darkBackground = Color(0xFF09161C);
  static const Color darkSurface = Color(0xFF11252F);
  static const Color darkSurfaceSubdued = Color(0xFF0D1D25);
  static const Color darkPrimaryText = Color(0xFFECFEFF);
  static const Color darkSecondaryText = Color(0xFF94B3C2);
  static const Color darkOutline = Color(0xFF1E3A47);
  static const Color darkSnackBarSurface = Color(0xFF193240);
  static const Color darkError = Color(0xFFF2555A);
}
