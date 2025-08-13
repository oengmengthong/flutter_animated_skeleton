import 'package:flutter/material.dart';
import '../skeleton_theme.dart';

/// A circular skeleton loading placeholder.
class CircleSkeleton extends StatelessWidget {
  /// Creates a circular skeleton.
  const CircleSkeleton({
    super.key,
    this.size = 40.0,
  });

  /// The size (diameter) of the circular skeleton.
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = SkeletonTheme.of(context);
    final scaledSize = size * theme.density;

    return Container(
      width: scaledSize,
      height: scaledSize,
      decoration: BoxDecoration(
        color: theme.baseColor,
        shape: BoxShape.circle,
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
