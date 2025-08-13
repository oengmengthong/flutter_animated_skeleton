import 'package:flutter/material.dart';
import '../skeleton_theme.dart';

/// A rectangular skeleton loading placeholder.
class RectSkeleton extends StatelessWidget {
  /// Creates a rectangular skeleton.
  const RectSkeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  /// The width of the skeleton. If null, takes available width.
  final double? width;

  /// The height of the skeleton. If null, takes available height.
  final double? height;

  /// The border radius of the skeleton.
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = SkeletonTheme.of(context);

    return Container(
      width: width != null ? width! * theme.density : null,
      height: height != null ? height! * theme.density : null,
      decoration: BoxDecoration(
        color: theme.baseColor,
        borderRadius: borderRadius != null
            ? BorderRadius.circular(borderRadius!.topLeft.x * theme.density)
            : null,
        boxShadow: theme.elevation > 0
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: theme.elevation * theme.density,
                  offset: Offset(0, theme.elevation * theme.density * 0.5),
                ),
              ]
            : null,
      ),
    );
  }
}
