import 'package:flutter/material.dart';

/// Responsive Utilities
/// Helper class for responsive design calculations
class ResponsiveUtils {
  final BuildContext context;

  ResponsiveUtils(this.context);

  /// Get screen width
  double get width => MediaQuery.of(context).size.width;

  /// Get screen height
  double get height => MediaQuery.of(context).size.height;

  /// Check if device is mobile
  bool get isMobile => width < 600;

  /// Check if device is tablet
  bool get isTablet => width >= 600 && width < 1024;

  /// Check if device is desktop
  bool get isDesktop => width >= 1024;

  /// Get responsive padding
  double get padding {
    if (isMobile) return 12.0;
    if (isTablet) return 16.0;
    return 20.0;
  }

  /// Get responsive margin
  double get margin {
    if (isMobile) return 16.0;
    if (isTablet) return 20.0;
    return 24.0;
  }

  /// Get responsive avatar size
  double get avatarSize {
    if (isMobile) return 25.0;
    if (isTablet) return 30.0;
    return 35.0;
  }

  /// Get responsive icon size
  double get iconSize {
    if (isMobile) return 16.0;
    if (isTablet) return 18.0;
    return 20.0;
  }

  /// Get responsive title font size
  double get titleFontSize {
    if (isMobile) return 16.0;
    if (isTablet) return 18.0;
    return 20.0;
  }

  /// Get responsive body font size
  double get bodyFontSize {
    if (isMobile) return 14.0;
    if (isTablet) return 15.0;
    return 16.0;
  }

  /// Get number of grid columns
  int get gridColumns {
    if (isMobile) return 1;
    if (isTablet) return 2;
    return 3;
  }

  /// Get responsive value based on device type
  T getValue<T>({required T mobile, T? tablet, T? desktop}) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }
}
