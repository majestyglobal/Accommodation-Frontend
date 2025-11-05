import 'package:flutter/material.dart';

/// A centralized responsive utility to use across your app.
///
/// Usage:
///   Responsive.init(context);
///   if (Responsive.isPhone) ...
///
class Responsive {
  static late double _width;
  static late double _height;

  // Initialize once per screen (usually in build method)
  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;
    _width = size.width;
    _height = size.height;
  }

  // Device type helpers
  static bool get isPhone => _width < 600;
  static bool get isTablet => _width >= 600 && _width < 1024;
  static bool get isLaptop => _width >= 1024;

  // Optional getters
  static double get width => _width;
  static double get height => _height;

  static String get deviceType =>
      isPhone ? "phone" : isTablet ? "tablet" : "laptop";

  /// A handy helper to choose different values based on device
  static T responsiveValue<T>({
    T? phone,
    T? tablet,
    required T laptop,
  }) {
    if (isPhone && phone != null) return phone;
    if (isTablet && tablet != null) return tablet;
    return laptop;
  }
}
