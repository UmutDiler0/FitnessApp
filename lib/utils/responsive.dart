import 'package:flutter/material.dart';

class Responsive {
  final BuildContext context;

  Responsive(this.context);

  // Get screen width
  double get width => MediaQuery.of(context).size.width;

  // Get screen height
  double get height => MediaQuery.of(context).size.height;

  // Check if device is mobile (width < 600)
  bool get isMobile => width < 600;

  // Check if device is tablet (600 <= width < 1024)
  bool get isTablet => width >= 600 && width < 1024;

  // Check if device is desktop (width >= 1024)
  bool get isDesktop => width >= 1024;

  // Responsive width percentage
  double wp(double percentage) => width * (percentage / 100);

  // Responsive height percentage
  double hp(double percentage) => height * (percentage / 100);

  // Responsive font size
  double sp(double size) {
    if (isMobile) return size;
    if (isTablet) return size * 1.2;
    return size * 1.4;
  }

  // Responsive padding
  double get basePadding {
    if (isMobile) return 20.0;
    if (isTablet) return 32.0;
    return 48.0;
  }

  // Responsive spacing
  double get baseSpacing {
    if (isMobile) return 16.0;
    if (isTablet) return 24.0;
    return 32.0;
  }

  // Responsive icon size
  double iconSize(double baseSize) {
    if (isMobile) return baseSize;
    if (isTablet) return baseSize * 1.3;
    return baseSize * 1.5;
  }

  // Responsive button height
  double get buttonHeight {
    if (isMobile) return 50.0;
    if (isTablet) return 56.0;
    return 64.0;
  }

  // Max content width for large screens
  double get maxContentWidth {
    if (isMobile) return width;
    if (isTablet) return 600;
    return 800;
  }

  // Responsive border radius
  double borderRadius(double baseRadius) {
    if (isMobile) return baseRadius;
    if (isTablet) return baseRadius * 1.2;
    return baseRadius * 1.4;
  }
}

// Extension for easy access
extension ResponsiveExtension on BuildContext {
  Responsive get responsive => Responsive(this);
}
