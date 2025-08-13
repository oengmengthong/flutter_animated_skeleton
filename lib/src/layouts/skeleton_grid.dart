import 'package:flutter/material.dart';

/// A skeleton loading placeholder for grid views.
class SkeletonGrid extends StatelessWidget {
  /// Creates a skeleton grid with maximum cross-axis extent.
  const SkeletonGrid.extent({
    super.key,
    required this.maxCrossAxisExtent,
    required this.itemCount,
    required this.itemBuilder,
    this.mainAxisSpacing = 0.0,
    this.crossAxisSpacing = 0.0,
    this.childAspectRatio = 1.0,
    this.padding,
    this.shrinkWrap = false,
    this.physics,
  })  : _gridType = _GridType.extent,
        crossAxisCount = null;

  /// Creates a skeleton grid with a fixed number of columns.
  const SkeletonGrid.count({
    super.key,
    required this.crossAxisCount,
    required this.itemCount,
    required this.itemBuilder,
    this.mainAxisSpacing = 0.0,
    this.crossAxisSpacing = 0.0,
    this.childAspectRatio = 1.0,
    this.padding,
    this.shrinkWrap = false,
    this.physics,
  })  : _gridType = _GridType.count,
        maxCrossAxisExtent = null;

  final _GridType _gridType;

  /// Maximum cross-axis extent for extent-based grids.
  final double? maxCrossAxisExtent;

  /// Number of columns for count-based grids.
  final int? crossAxisCount;

  /// The number of items in the skeleton grid.
  final int itemCount;

  /// Builder function for each skeleton item.
  final Widget Function(BuildContext context, int index) itemBuilder;

  /// Spacing between items on the main axis.
  final double mainAxisSpacing;

  /// Spacing between items on the cross axis.
  final double crossAxisSpacing;

  /// Aspect ratio of each grid item.
  final double childAspectRatio;

  /// Optional padding for the grid.
  final EdgeInsetsGeometry? padding;

  /// Whether the grid should shrink-wrap its contents.
  final bool shrinkWrap;

  /// The scroll physics for the grid.
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    final delegate = _gridType == _GridType.extent
        ? SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: maxCrossAxisExtent!,
            mainAxisSpacing: mainAxisSpacing,
            crossAxisSpacing: crossAxisSpacing,
            childAspectRatio: childAspectRatio,
          )
        : SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount!,
            mainAxisSpacing: mainAxisSpacing,
            crossAxisSpacing: crossAxisSpacing,
            childAspectRatio: childAspectRatio,
          );

    return GridView.builder(
      gridDelegate: delegate,
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
    );
  }
}

enum _GridType { extent, count }
