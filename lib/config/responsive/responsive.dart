import 'package:flutter/material.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const Responsive({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext ctx) => MediaQuery.sizeOf(ctx).width < 650;
  static bool isTablet(BuildContext ctx) =>
      MediaQuery.sizeOf(ctx).width >= 650 && MediaQuery.sizeOf(ctx).width < 900;
  static bool isDesktop(BuildContext ctx) =>
      MediaQuery.sizeOf(ctx).width >= 900;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 650) return mobile;
    if (w < 900) return tablet;
    return desktop;
  }
}
