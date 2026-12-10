import 'package:material_ui/material_ui.dart';

/// Assessment palette and semantic color tokens.
abstract final class AppColors {
  // Assessment core palette
  static const Color primary = Color(0xFF0891B2);
  static const Color lightBackground = Color(0xFFEEF8FB);
  static const Color lightTintAccent = Color(0xFFE6F6FA);
  static const Color primaryText = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light theme supporting surfaces & borders
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubdued = Color(0xFFF7FBFD);
  static const Color lightSecondaryText = Color(0xFF4B6673);
  static const Color lightOutline = Color(0xFFD5EBF1);
  static const Color lightAppBarDivider = Color(0xFFE0F0F5);

  // Dark theme counterparts
  static const Color darkPrimary = Color(0xFF22D3EE);
  static const Color darkBackground = Color(0xFF08141A);
  static const Color darkSurface = Color(0xFF10232D);
  static const Color darkSurfaceSubdued = Color(0xFF0C1B23);
  static const Color darkPrimaryText = Color(0xFFECFEFF);
  static const Color darkSecondaryText = Color(0xFF94B3C2);
  static const Color darkOutline = Color(0xFF1C3845);
  static const Color darkAppBarDivider = Color(0xFF162D38);
  static const Color darkSnackBarSurface = Color(0xFF17313F);
  static const Color darkError = Color(0xFFF2555A);
}
