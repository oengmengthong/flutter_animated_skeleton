import 'package:flutter/material.dart';
import '../primitives/circle_skeleton.dart';
import '../primitives/line_skeleton.dart';
import '../primitives/rounded_skeleton.dart';
import '../skeleton_theme.dart';

/// A skeleton loading placeholder that mimics a ListTile.
class SkeletonListTile extends StatelessWidget {
  /// Creates a skeleton list tile.
  const SkeletonListTile({
    super.key,
    this.hasLeading = true,
    this.hasTrailing = false,
    this.titleLines = 1,
    this.subtitleLines = 0,
    this.leadingSize = 40.0,
    this.padding,
  });

  /// Whether to show a leading element (typically a circle).
  final bool hasLeading;

  /// Whether to show a trailing element.
  final bool hasTrailing;

  /// Number of title lines to show.
  final int titleLines;

  /// Number of subtitle lines to show.
  final int subtitleLines;

  /// Size of the leading element.
  final double leadingSize;

  /// Optional padding for the list tile.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = SkeletonTheme.of(context);
    final defaultPadding = EdgeInsets.symmetric(
      horizontal: 16.0 * theme.density,
      vertical: 12.0 * theme.density,
    );

    return Container(
      padding: padding ?? defaultPadding,
      child: Row(
        children: [
          if (hasLeading) ...[
            CircleSkeleton(size: leadingSize),
            SizedBox(width: 16.0 * theme.density),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title lines
                for (int i = 0; i < titleLines; i++) ...[
                  LineSkeleton(
                    width: i == titleLines - 1 ? null : double.infinity,
                    height: 16.0,
                  ),
                  if (i < titleLines - 1 || subtitleLines > 0)
                    SizedBox(height: 8.0 * theme.density),
                ],
                // Subtitle lines
                for (int i = 0; i < subtitleLines; i++) ...[
                  LineSkeleton(
                    width: i == subtitleLines - 1
                        ? MediaQuery.of(context).size.width * 0.6
                        : double.infinity,
                    height: 14.0,
                  ),
                  if (i < subtitleLines - 1)
                    SizedBox(height: 6.0 * theme.density),
                ],
              ],
            ),
          ),
          if (hasTrailing) ...[
            SizedBox(width: 16.0 * theme.density),
            RoundedSkeleton(
              width: 24.0,
              height: 24.0,
              borderRadius: 4.0,
            ),
          ],
        ],
      ),
    );
  }
}
