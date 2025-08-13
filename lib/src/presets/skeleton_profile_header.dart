import 'package:flutter/material.dart';
import '../primitives/circle_skeleton.dart';
import '../primitives/line_skeleton.dart';
import '../skeleton_theme.dart';

/// A skeleton loading placeholder that mimics a profile header.
class SkeletonProfileHeader extends StatelessWidget {
  /// Creates a skeleton profile header.
  const SkeletonProfileHeader({
    super.key,
    this.avatarSize = 56.0,
    this.titleWidth = 0.6,
    this.subtitleWidth = 0.35,
    this.hasSubtitle = true,
    this.padding,
  });

  /// Size of the avatar circle.
  final double avatarSize;

  /// Width of the title as a fraction of available width.
  final double titleWidth;

  /// Width of the subtitle as a fraction of available width.
  final double subtitleWidth;

  /// Whether to show a subtitle.
  final bool hasSubtitle;

  /// Optional padding for the profile header.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = SkeletonTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final defaultPadding = EdgeInsets.all(16.0 * theme.density);

    return Container(
      padding: padding ?? defaultPadding,
      child: Row(
        children: [
          // Avatar
          CircleSkeleton(size: avatarSize),

          SizedBox(width: 16.0 * theme.density),

          // Profile info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title/Name
                LineSkeleton(
                  width: screenWidth * titleWidth,
                  height: 20.0,
                ),

                if (hasSubtitle) ...[
                  SizedBox(height: 8.0 * theme.density),
                  // Subtitle/Username
                  LineSkeleton(
                    width: screenWidth * subtitleWidth,
                    height: 16.0,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
