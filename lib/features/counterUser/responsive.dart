import 'package:flutter/material.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    Key? key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  }) : super(key: key);

// This size work fine on my design, maybe you need some customization depends on your design

  // This isMobile, isTablet, isDesktop help us later
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 850;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1100 &&
      MediaQuery.of(context).size.width >= 850;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    // If our width is more than 1100 then we consider it a desktop
    if (_size.width >= 1100) {
      return desktop;
    }
    // If width it less then 1100 and more then 850 we consider it as tablet
    else if (_size.width >= 850 && tablet != null) {
      return tablet!;
    }
    // Or less then that we called it mobile
    else {
      return mobile;
    }
  }
}




class Responsive2 {
  /// Returns true if the device width is considered mobile
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 850;

  /// Returns true if the device width is considered tablet
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 850 &&
      MediaQuery.of(context).size.width < 1100;

  /// Returns true if the device width is considered laptop
  static bool isLaptop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  /// Returns screen width
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Returns screen height
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Returns a value depending on the device type
  static T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T laptop,
  }) {
    if (isLaptop(context)) return laptop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }

  /// Optional: returns a string representing the device type
  static String deviceType(BuildContext context) {
    if (isMobile(context)) return "mobile";
    if (isTablet(context)) return "tablet";
    return "laptop";
  }
}
