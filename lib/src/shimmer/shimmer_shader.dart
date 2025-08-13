import 'dart:ui' as ui;
import 'package:flutter/material.dart';

/// A wrapper for fragment shader-based shimmer effects.
class ShimmerShader {
  /// Creates a shimmer shader wrapper.
  ShimmerShader({
    required this.baseColor,
    required this.highlightColor,
    required this.direction,
  });

  /// The base color of the shimmer.
  final Color baseColor;

  /// The highlight color of the shimmer.
  final Color highlightColor;

  /// The direction of the shimmer animation.
  final Axis direction;

  ui.FragmentProgram? _program;
  ui.Shader? _shader;

  /// Initializes the shader program.
  Future<void> initialize() async {
    try {
      _program = await ui.FragmentProgram.fromAsset(
          'lib/src/shimmer/shaders/shimmer.frag');
    } catch (e) {
      // Shader loading failed, will fallback to gradient
      debugPrint('Failed to load shimmer shader: $e');
    }
  }

  /// Creates a shader for the given size and animation value.
  ui.Shader? createShader(Size size, double animationValue) {
    if (_program == null) return null;

    try {
      _shader = _program!.fragmentShader();

      // Fragment shaders in Flutter use a different API for uniforms
      // For now, we'll use the gradient fallback and implement proper shader later
      return null;
    } catch (e) {
      debugPrint('Failed to create shader: $e');
      return null;
    }
  }

  /// Disposes of the shader resources.
  void dispose() {
    _shader?.dispose();
    _shader = null;
  }
}

/// A custom painter that uses fragment shaders for shimmer effects.
class ShaderShimmerPainter extends CustomPainter {
  /// Creates a shader shimmer painter.
  const ShaderShimmerPainter({
    required this.shimmerShader,
    required this.animationValue,
    required this.fallbackPainter,
  });

  /// The shimmer shader wrapper.
  final ShimmerShader shimmerShader;

  /// The current animation value.
  final double animationValue;

  /// Fallback painter when shader is not available.
  final CustomPainter fallbackPainter;

  @override
  void paint(Canvas canvas, Size size) {
    final shader = shimmerShader.createShader(size, animationValue);

    if (shader != null) {
      // Use the fragment shader
      final paint = Paint()..shader = shader;
      canvas.drawRect(Offset.zero & size, paint);
    } else {
      // Fallback to gradient-based painting
      fallbackPainter.paint(canvas, size);
    }
  }

  @override
  bool shouldRepaint(ShaderShimmerPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.shimmerShader != shimmerShader ||
        fallbackPainter.shouldRepaint(oldDelegate.fallbackPainter);
  }
}
