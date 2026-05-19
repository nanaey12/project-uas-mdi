import 'package:flutter/material.dart';

class Resp {
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Kolom grid: 2 mobile / 3 tablet / 4 desktop / 5 wide
  static int gridColumns(BuildContext context) {
    final w = width(context);
    if (w >= 1200) return 5;
    if (w >= 900)  return 4;
    if (w >= 600)  return 3;
    return 2;
  }

  /// Padding horizontal
  static double hPadding(BuildContext context) {
    final w = width(context);
    if (w >= 1200) return 48;
    if (w >= 900)  return 36;
    if (w >= 600)  return 24;
    return 14;
  }

  static bool isMobile(BuildContext context)  => width(context) < 600;
  static bool isTablet(BuildContext context)  => width(context) >= 600 && width(context) < 900;
  static bool isDesktop(BuildContext context) => width(context) >= 900;
}