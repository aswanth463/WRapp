import 'package:material_ui/material_ui.dart';

abstract final class AppConstants {
  static const String appName = 'Filevia';
  static const String appTagline = 'Organize, browse, and find your files effortlessly';
  static const String appVersion = '1.0.0';

  // Responsive breakpoints (logical pixels)
  static const double compactBreakpoint = 600;
  static const double mediumBreakpoint = 960;

  // Layout spacing
  static const double maxContentWidth = 1120;
  static const double pagePaddingMobile = 16;
  static const double pagePaddingDesktop = 24;
}
