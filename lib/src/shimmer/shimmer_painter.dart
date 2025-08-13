import 'package:flutter/material.dart';

/// A custom painter that creates shimmer effects using gradients.
class ShimmerPainter extends CustomPainter {
  /// Creates a shimmer painter.
  const ShimmerPainter({
    required this.baseColor,
    required this.highlightColor,
    required this.animationValue,
    required this.direction,
    required this.intensity,
  });

  /// The base color of the shimmer.
  final Color baseColor;

  /// The highlight color of the shimmer.
  final Color highlightColor;

  /// The current animation value (-1.0 to 1.0).
  final double animationValue;

  /// The direction of the shimmer animation.
  final Axis direction;

  /// The intensity of the shimmer effect (0.0 to 1.0).
  final double intensity;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // Calculate gradient positions
    final double gradientWidth = intensity * 2;
    final double start = animationValue - gradientWidth / 2;
    final double end = animationValue + gradientWidth / 2;

    // Create gradient based on direction
    final Gradient gradient = direction == Axis.horizontal
        ? LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [
              (start + 1) / 2,
              (animationValue + 1) / 2,
              (end + 1) / 2,
            ].map((stop) => stop.clamp(0.0, 1.0)).toList(),
            colors: [
              baseColor,
              highlightColor,
              baseColor,
            ],
          )
        : LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [
              (start + 1) / 2,
              (animationValue + 1) / 2,
              (end + 1) / 2,
            ].map((stop) => stop.clamp(0.0, 1.0)).toList(),
            colors: [
              baseColor,
              highlightColor,
              baseColor,
            ],
          );

    final paint = Paint()..shader = gradient.createShader(rect);

    canvas.drawRect(rect, paint);
  }

  @override
  bool shouldRepaint(ShimmerPainter oldDelegate) {
    return oldDelegate.baseColor != baseColor ||
        oldDelegate.highlightColor != highlightColor ||
        oldDelegate.animationValue != animationValue ||
        oldDelegate.direction != direction ||
        oldDelegate.intensity != intensity;
  }
}
