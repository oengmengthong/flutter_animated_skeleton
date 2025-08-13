import 'package:flutter/material.dart';
import 'skeleton_theme.dart';
import 'shimmer/shimmer_painter.dart';
import 'shimmer/shimmer_shader.dart';
import 'utils/animation_utils.dart';

/// A widget that provides skeleton loading with shimmer effects.
class SkeletonLoader extends StatefulWidget {
  /// Creates a skeleton loader.
  const SkeletonLoader({
    super.key,
    required this.child,
    this.enabled = true,
    this.shimmer = true,
    this.duration = const Duration(milliseconds: 900),
    this.curve = Curves.linear,
    this.intensity = 0.25,
    this.direction = Axis.horizontal,
    this.borderRadius,
    this.theme,
  });

  /// The child widget to apply skeleton loading to.
  final Widget child;

  /// Whether the skeleton loading is enabled.
  final bool enabled;

  /// Whether to show shimmer effects.
  final bool shimmer;

  /// The duration of the shimmer animation.
  final Duration duration;

  /// The curve of the shimmer animation.
  final Curve curve;

  /// The intensity of the shimmer effect (0.0 to 1.0).
  final double intensity;

  /// The direction of the shimmer animation.
  final Axis direction;

  /// Optional border radius for clipping.
  final BorderRadius? borderRadius;

  /// Optional theme override for this loader.
  final SkeletonThemeData? theme;

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with TickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;
  ShimmerShader? _shimmerShader;

  @override
  void initState() {
    super.initState();
    _initializeShimmer();
  }

  void _initializeShimmer() {
    _shimmerController = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _shimmerAnimation = AnimationUtils.createShimmerAnimation(
      _shimmerController,
      curve: widget.curve,
    );

    if (widget.shimmer && widget.enabled) {
      _shimmerController.repeat();
    }

    // Initialize shader for GPU-based shimmer
    _initializeShader();
  }

  Future<void> _initializeShader() async {
    final theme = widget.theme ?? SkeletonTheme.of(context);
    _shimmerShader = ShimmerShader(
      baseColor: theme.baseColor,
      highlightColor: theme.highlightColor,
      direction: widget.direction,
    );
    await _shimmerShader!.initialize();
  }

  @override
  void didUpdateWidget(SkeletonLoader oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _shimmerController.duration = widget.duration;
    }

    if (oldWidget.enabled != widget.enabled ||
        oldWidget.shimmer != widget.shimmer) {
      if (widget.shimmer && widget.enabled) {
        _shimmerController.repeat();
      } else {
        _shimmerController.stop();
      }
    }

    if (oldWidget.curve != widget.curve) {
      _shimmerAnimation = AnimationUtils.createShimmerAnimation(
        _shimmerController,
        curve: widget.curve,
      );
    }
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _shimmerShader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    final theme = widget.theme ?? SkeletonTheme.of(context);

    if (!widget.shimmer) {
      // Static skeleton without shimmer
      return Container(
        decoration: BoxDecoration(
          color: theme.baseColor,
          borderRadius: widget.borderRadius,
        ),
        child: widget.child,
      );
    }

    // Animated skeleton with shimmer
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return ClipRRect(
          borderRadius: widget.borderRadius ?? BorderRadius.zero,
          child: CustomPaint(
            painter: _createShimmerPainter(theme),
            child: widget.child,
          ),
        );
      },
    );
  }

  CustomPainter _createShimmerPainter(SkeletonThemeData theme) {
    final fallbackPainter = ShimmerPainter(
      baseColor: theme.baseColor,
      highlightColor: theme.highlightColor,
      animationValue: _shimmerAnimation.value,
      direction: widget.direction,
      intensity: widget.intensity,
    );

    if (_shimmerShader != null) {
      return ShaderShimmerPainter(
        shimmerShader: _shimmerShader!,
        animationValue: _shimmerAnimation.value,
        fallbackPainter: fallbackPainter,
      );
    }

    return fallbackPainter;
  }
}
