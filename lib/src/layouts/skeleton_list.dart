import 'package:flutter/material.dart';

/// A skeleton loading placeholder for list views.
class SkeletonList extends StatelessWidget {
  /// Creates a skeleton list with a specific item count.
  const SkeletonList.itemCount({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.separatorBuilder,
    this.padding,
    this.shrinkWrap = false,
    this.physics,
  });

  /// The number of items in the skeleton list.
  final int itemCount;

  /// Builder function for each skeleton item.
  final Widget Function(BuildContext context, int index) itemBuilder;

  /// Optional builder function for separators between items.
  final Widget Function(BuildContext context, int index)? separatorBuilder;

  /// Optional padding for the list.
  final EdgeInsetsGeometry? padding;

  /// Whether the list should shrink-wrap its contents.
  final bool shrinkWrap;

  /// The scroll physics for the list.
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    if (separatorBuilder != null) {
      return ListView.separated(
        itemCount: itemCount,
        itemBuilder: itemBuilder,
        separatorBuilder: separatorBuilder!,
        padding: padding,
        shrinkWrap: shrinkWrap,
        physics: physics,
      );
    }

    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
    );
  }
}
