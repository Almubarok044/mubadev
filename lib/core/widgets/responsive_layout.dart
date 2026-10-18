import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  // ============================================================
  // BREAKPOINT (BERDASARKAN VIEWPORT WIDTH)
  // ============================================================

  static bool isMobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width < 768;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= 768 && width < 1024;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 1024;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    // ============================================================
    // MOBILE (< 768px)
    // ============================================================
    if (width < 768) {
      return mobile;
    }

    // ============================================================
    // TABLET (768px - 1023px)
    // ============================================================
    if (width < 1024) {
      return tablet ?? desktop;
    }

    // ============================================================
    // DESKTOP (>= 1024px, termasuk Laptop 1366x768 & Desktop 1080p)
    // ============================================================
    return desktop;
  }
}
