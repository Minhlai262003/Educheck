class ResponsiveUtils {
  static double getResponsiveFontSize(
    double screenWidth,
    double defaultSize,
    double mobileSize,
  ) {
    // Always return mobile size since this is a mobile-only app
    return mobileSize;
  }

  // You might still want to handle different mobile device sizes
  static double getAdaptiveMobileSize(double screenWidth, double baseSize) {
    // Scale based on screen width compared to a reference width (e.g., 360dp)
    final double scaleFactor = screenWidth / 360;
    return baseSize * scaleFactor.clamp(0.8, 1.2);
  }
}
