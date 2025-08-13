import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_animated_skeleton/flutter_animated_skeleton.dart';

void main() {
  group('Flutter Animated Skeleton', () {
    testWidgets('SkeletonTheme provides correct theme data',
        (WidgetTester tester) async {
      final themeData = SkeletonThemeData.light();

      await tester.pumpWidget(
        MaterialApp(
          home: SkeletonTheme(
            data: themeData,
            child: Builder(
              builder: (context) {
                final theme = SkeletonTheme.of(context);
                expect(theme.baseColor, themeData.baseColor);
                expect(theme.highlightColor, themeData.highlightColor);
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
    });

    testWidgets('RectSkeleton renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RectSkeleton(
              width: 100,
              height: 50,
            ),
          ),
        ),
      );

      expect(find.byType(RectSkeleton), findsOneWidget);
    });

    testWidgets('CircleSkeleton renders correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CircleSkeleton(size: 40),
          ),
        ),
      );

      expect(find.byType(CircleSkeleton), findsOneWidget);
    });

    testWidgets('SkeletonLoader can be disabled', (WidgetTester tester) async {
      const testWidget = Text('Test Content');

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SkeletonLoader(
              enabled: false,
              child: testWidget,
            ),
          ),
        ),
      );

      expect(find.text('Test Content'), findsOneWidget);
    });

    testWidgets('SkeletonListTile renders with different configurations',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SkeletonListTile(
              hasLeading: true,
              titleLines: 2,
              subtitleLines: 1,
              hasTrailing: true,
            ),
          ),
        ),
      );

      expect(find.byType(SkeletonListTile), findsOneWidget);
    });

    testWidgets('SkeletonCard renders with image', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SkeletonCard(
              hasImage: true,
              titleLines: 2,
              subtitleLines: 1,
            ),
          ),
        ),
      );

      expect(find.byType(SkeletonCard), findsOneWidget);
    });
  });
}
