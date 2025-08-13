import 'package:flutter/material.dart';

/// Theme data for skeleton loading components.
class SkeletonThemeData {
  /// The base color of skeleton elements.
  final Color baseColor;

  /// The highlight color used for shimmer effects.
  final Color highlightColor;

  /// Optional accent color for gradient stops.
  final Color accentColor;

  /// Density scaling factor for skeleton elements (0.75-1.5).
  final double density;

  /// Optional elevation for card-like skeleton elements.
  final double elevation;

  /// The brightness of the theme.
  final Brightness brightness;

  /// Creates a [SkeletonThemeData].
  const SkeletonThemeData({
    required this.baseColor,
    required this.highlightColor,
    this.accentColor = const Color(0x00000000),
    this.density = 1.0,
    this.elevation = 0.0,
    this.brightness = Brightness.light,
  });

  /// Creates a light theme for skeleton loading.
  factory SkeletonThemeData.light() {
    return const SkeletonThemeData(
      baseColor: Color(0xFFE0E0E0),
      highlightColor: Color(0xFFF5F5F5),
      accentColor: Color(0xFFFFFFFF),
      density: 1.0,
      elevation: 0.0,
      brightness: Brightness.light,
    );
  }

  /// Creates a dark theme for skeleton loading.
  factory SkeletonThemeData.dark() {
    return const SkeletonThemeData(
      baseColor: Color(0xFF424242),
      highlightColor: Color(0xFF616161),
      accentColor: Color(0xFF757575),
      density: 1.0,
      elevation: 0.0,
      brightness: Brightness.dark,
    );
  }

  /// Creates a copy of this theme data with the given fields replaced.
  SkeletonThemeData copyWith({
    Color? baseColor,
    Color? highlightColor,
    Color? accentColor,
    double? density,
    double? elevation,
    Brightness? brightness,
  }) {
    return SkeletonThemeData(
      baseColor: baseColor ?? this.baseColor,
      highlightColor: highlightColor ?? this.highlightColor,
      accentColor: accentColor ?? this.accentColor,
      density: density ?? this.density,
      elevation: elevation ?? this.elevation,
      brightness: brightness ?? this.brightness,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SkeletonThemeData &&
        other.baseColor == baseColor &&
        other.highlightColor == highlightColor &&
        other.accentColor == accentColor &&
        other.density == density &&
        other.elevation == elevation &&
        other.brightness == brightness;
  }

  @override
  int get hashCode {
    return Object.hash(
      baseColor,
      highlightColor,
      accentColor,
      density,
      elevation,
      brightness,
    );
  }
}

/// An inherited widget that defines the skeleton theme for its descendants.
class SkeletonTheme extends InheritedWidget {
  /// Creates a skeleton theme.
  const SkeletonTheme({
    super.key,
    required this.data,
    required super.child,
  });

  /// The theme data for skeleton loading components.
  final SkeletonThemeData data;

  /// Returns the [SkeletonThemeData] from the closest [SkeletonTheme] ancestor.
  /// If there is no ancestor, it returns [SkeletonThemeData.light].
  static SkeletonThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<SkeletonTheme>();
    return theme?.data ?? SkeletonThemeData.light();
  }

  @override
  bool updateShouldNotify(SkeletonTheme oldWidget) {
    return data != oldWidget.data;
  }
}
