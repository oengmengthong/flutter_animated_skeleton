import 'package:flutter/material.dart';
import '../primitives/rect_skeleton.dart';
import '../primitives/line_skeleton.dart';
import '../primitives/rounded_skeleton.dart';
import '../skeleton_theme.dart';

/// A skeleton loading placeholder that mimics a Card.
class SkeletonCard extends StatelessWidget {
  /// Creates a skeleton card.
  const SkeletonCard({
    super.key,
    this.hasImage = true,
    this.titleLines = 2,
    this.subtitleLines = 2,
    this.actionCount = 2,
    this.imageHeight = 200.0,
    this.padding,
    this.margin,
  });

  /// Whether to show an image at the top.
  final bool hasImage;

  /// Number of title lines to show.
  final int titleLines;

  /// Number of subtitle lines to show.
  final int subtitleLines;

  /// Number of action buttons to show at the bottom.
  final int actionCount;

  /// Height of the image area.
  final double imageHeight;

  /// Optional padding for the card content.
  final EdgeInsetsGeometry? padding;

  /// Optional margin for the card.
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final theme = SkeletonTheme.of(context);
    final defaultPadding = EdgeInsets.all(16.0 * theme.density);
    final defaultMargin = EdgeInsets.all(8.0 * theme.density);

    return Container(
      margin: margin ?? defaultMargin,
      decoration: BoxDecoration(
        color: theme.baseColor,
        borderRadius: BorderRadius.circular(12.0 * theme.density),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image area
          if (hasImage)
            RectSkeleton(
              width: double.infinity,
              height: imageHeight,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(12.0 * theme.density),
              ),
            ),

          // Content area
          Container(
            padding: padding ?? defaultPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title lines
                for (int i = 0; i < titleLines; i++) ...[
                  LineSkeleton(
                    width: i == titleLines - 1
                        ? MediaQuery.of(context).size.width * 0.7
                        : double.infinity,
                    height: 18.0,
                  ),
                  if (i < titleLines - 1 || subtitleLines > 0)
                    SizedBox(height: 8.0 * theme.density),
                ],

                // Subtitle lines
                for (int i = 0; i < subtitleLines; i++) ...[
                  LineSkeleton(
                    width: i == subtitleLines - 1
                        ? MediaQuery.of(context).size.width * 0.5
                        : double.infinity,
                    height: 14.0,
                  ),
                  if (i < subtitleLines - 1)
                    SizedBox(height: 6.0 * theme.density),
                ],

                // Actions
                if (actionCount > 0) ...[
                  SizedBox(height: 16.0 * theme.density),
                  Row(
                    children: [
                      for (int i = 0; i < actionCount; i++) ...[
                        RoundedSkeleton(
                          width: 80.0,
                          height: 36.0,
                          borderRadius: 18.0,
                        ),
                        if (i < actionCount - 1)
                          SizedBox(width: 12.0 * theme.density),
                      ],
                    ],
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
