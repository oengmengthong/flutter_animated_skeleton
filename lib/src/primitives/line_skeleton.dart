import 'package:flutter/material.dart';
import '../skeleton_theme.dart';

/// A line skeleton loading placeholder.
class LineSkeleton extends StatelessWidget {
  /// Creates a line skeleton.
  const LineSkeleton({
    super.key,
    this.width,
    this.height = 12.0,
  });

  /// The width of the line skeleton. If null, takes available width.
  final double? width;

  /// The height of the line skeleton.
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = SkeletonTheme.of(context);
    final scaledHeight = height * theme.density;

    return Container(
      width: width != null ? width! * theme.density : null,
      height: scaledHeight,
      decoration: BoxDecoration(
        color: theme.baseColor,
        borderRadius: BorderRadius.circular(scaledHeight / 2),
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
