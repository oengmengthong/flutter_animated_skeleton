import 'package:flutter/material.dart';

/// A utility class for shimmer animation calculations.
class AnimationUtils {
  /// Creates a smooth shimmer animation tween.
  static Animation<double> createShimmerAnimation(
    AnimationController controller, {
    Curve curve = Curves.linear,
  }) {
    return Tween<double>(
      begin: -1.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: curve,
    ));
  }

  /// Calculates the shimmer progress for a given position and time.
  static double calculateShimmerProgress(
    double position,
    double animationValue,
    double intensity,
  ) {
    final double start = animationValue - intensity;
    final double end = animationValue + intensity;

    if (position < start || position > end) {
      return 0.0;
    }

    if (position <= animationValue) {
      return (position - start) / intensity;
    } else {
      return 1.0 - (position - animationValue) / intensity;
    }
  }
}

/// A utility class for shape-related calculations.
class ShapeUtils {
  /// Clips a rectangle with the given border radius.
  static Path clipPath(Size size, BorderRadius? borderRadius) {
    final path = Path();
    if (borderRadius == null) {
      path.addRect(Offset.zero & size);
    } else {
      path.addRRect(
        borderRadius.toRRect(Offset.zero & size),
      );
    }
    return path;
  }

  /// Calculates the appropriate border radius based on density.
  static BorderRadius? scaleBorderRadius(
    BorderRadius? borderRadius,
    double density,
  ) {
    if (borderRadius == null) return null;

    return BorderRadius.only(
      topLeft: Radius.circular(borderRadius.topLeft.x * density),
      topRight: Radius.circular(borderRadius.topRight.x * density),
      bottomLeft: Radius.circular(borderRadius.bottomLeft.x * density),
      bottomRight: Radius.circular(borderRadius.bottomRight.x * density),
    );
  }

  /// Scales a size based on density.
  static Size scaleSize(Size size, double density) {
    return Size(
      size.width * density,
      size.height * density,
    );
  }
}
