# flutter\_animated\_skeleton — Implementation Plan

A production‑ready, Impeller‑optimized skeleton/shimmer loader for Flutter.

---

## 0) TL;DR

- **Goal:** Smooth, GPU‑friendly skeletons with shimmer, gradients, and placeholders that auto‑compose into complex UIs.
- **Deliverables (Month 1):** v0.1.0 on pub.dev, example app, docs site, golden tests, performance benchmarks, launch post.

---

## 1) Milestones & Timeline (4 Weeks)

**Week 1 — Core & API**

- Initialize package & example app.
- Implement primitives: `RectSkeleton`, `CircleSkeleton`, `LineSkeleton`, `RoundedSkeleton`.
- Container: `SkeletonLoader` (shimmer off first; focus on layout & theming).
- Provide `SkeletonTheme` (light/dark, custom colors, animation durations).

**Week 2 — Shimmer & Impeller**

- Add GPU shimmer via `FragmentProgram` shader + `ShaderMask` fallback.
- Add `SkeletonList` & `SkeletonGrid` helpers for lists/grids.
- Add `Skeleton.auto()` helpers (preset compositions for common widgets: `ListTile`, `Card`, `ProfileHeader`).

**Week 3 — Performance & QA**

- Frame budget tests, image overdraw checks, DevTools profiles.
- Golden tests, widget tests, and API docs.
- Example app pages with toggles (duration, colors, density, shapes).

**Week 4 — Polish & Publish**

- README, CHANGELOG, CONTRIBUTING, CODE\_OF\_CONDUCT.
- CI: format, analyze, test, golden, size check.
- Publish **v0.1.0** to pub.dev; write technical blog.

---

## 2) Package Structure

```text
flutter_animated_skeleton/
├─ lib/
│  ├─ flutter_animated_skeleton.dart        # exports
│  ├─ src/
│  │  ├─ skeleton_loader.dart               # SkeletonLoader + theme + shimmer controller
│  │  ├─ skeleton_theme.dart                # SkeletonThemeData + InheritedWidget
│  │  ├─ primitives/
│  │  │  ├─ rect_skeleton.dart
│  │  │  ├─ circle_skeleton.dart
│  │  │  ├─ line_skeleton.dart
│  │  │  └─ rounded_skeleton.dart
│  │  ├─ layouts/
│  │  │  ├─ skeleton_list.dart              # list and grid helpers
│  │  │  └─ skeleton_grid.dart
│  │  ├─ presets/
│  │  │  ├─ skeleton_list_tile.dart         # auto-composed presets
│  │  │  ├─ skeleton_card.dart
│  │  │  └─ skeleton_profile_header.dart
│  │  ├─ shimmer/
│  │  │  ├─ shimmer_painter.dart            # CustomPainter fallback
│  │  │  ├─ shimmer_shader.dart             # FragmentProgram wrapper
│  │  │  └─ shaders/
│  │  │     └─ shimmer.frag                 # fragment shader asset
│  │  └─ utils/
│  │     ├─ animation_utils.dart
│  │     └─ shape_utils.dart
│  └─ src_devtools/ (optional, behind flag) # frame markers/hooks
├─ example/
│  ├─ lib/main.dart
│  └─ assets/shaders/shimmer.frag
├─ test/
│  ├─ skeleton_loader_test.dart
│  ├─ golden/
│  │  └─ ...
│  └─ shimmer_perf_test.dart
├─ analysis_options.yaml
├─ pubspec.yaml
├─ README.md
├─ CHANGELOG.md
├─ CONTRIBUTING.md
└─ LICENSE
```

---

## 3) Public API Design (v0.1.0)

```dart
// Entry-point export
library flutter_animated_skeleton;

export 'src/skeleton_loader.dart';
export 'src/skeleton_theme.dart';
export 'src/primitives/rect_skeleton.dart';
export 'src/primitives/circle_skeleton.dart';
export 'src/primitives/line_skeleton.dart';
export 'src/primitives/rounded_skeleton.dart';
export 'src/layouts/skeleton_list.dart';
export 'src/layouts/skeleton_grid.dart';
export 'src/presets/skeleton_list_tile.dart';
export 'src/presets/skeleton_card.dart';
export 'src/presets/skeleton_profile_header.dart';
```

### 3.1 `SkeletonLoader`

```dart
class SkeletonLoader extends StatelessWidget {
  const SkeletonLoader({
    super.key,
    required this.child,
    this.enabled = true,
    this.shimmer = true,
    this.duration = const Duration(milliseconds: 900),
    this.curve = Curves.linear,
    this.intensity = 0.25,           // shimmer highlight strength
    this.direction = Axis.horizontal, // or vertical
    this.borderRadius,
    this.theme,
  });

  final Widget child;
  final bool enabled;
  final bool shimmer;
  final Duration duration;
  final Curve curve;
  final double intensity;
  final Axis direction;
  final BorderRadius? borderRadius;
  final SkeletonThemeData? theme;
}
```

### 3.2 Theme

```dart
class SkeletonTheme extends InheritedWidget {
  const SkeletonTheme({super.key, required this.data, required super.child});
  final SkeletonThemeData data;
  static SkeletonThemeData of(BuildContext c);
}

class SkeletonThemeData {
  final Color baseColor;      // background bone
  final Color highlightColor; // shimmer band
  final Color accentColor;    // optional gradient stop
  final double density;       // spacing/size scaling 0.75–1.5
  final double elevation;     // optional shadow for cards
  final Brightness brightness;

  const SkeletonThemeData({
    required this.baseColor,
    required this.highlightColor,
    this.accentColor = const Color(0x00000000),
    this.density = 1.0,
    this.elevation = 0.0,
    this.brightness = Brightness.light,
  });

  factory SkeletonThemeData.light();
  factory SkeletonThemeData.dark();
}
```

### 3.3 Primitives

```dart
class RectSkeleton extends StatelessWidget { /* width, height, radius */ }
class CircleSkeleton extends StatelessWidget { /* size */ }
class LineSkeleton extends StatelessWidget { /* width, height=12 */ }
class RoundedSkeleton extends StatelessWidget { /* width, height, radius */ }
```

### 3.4 Presets

- `SkeletonListTile(titleLines: 1..3, hasLeading: true, hasTrailing: false)`
- `SkeletonCard(image: true, titleLines: 2, subtitleLines: 2, actions: 2)`
- `SkeletonProfileHeader(avatarSize: 56, titleWidth: .6, subtitleWidth: .35)`

### 3.5 Lists & Grids

- `SkeletonList.itemCount(int n, itemBuilder: ...)`
- `SkeletonGrid.extent(maxCrossAxisExtent: 160, count: 8, itemBuilder: ...)`

---

## 4) Shimmer Rendering (Impeller‑first)

### 4.1 Shader Asset

- Add `assets/shaders/shimmer.frag` (fragment shader) and reference in `pubspec.yaml`.
- Compile automatically via Flutter build; load with `FragmentProgram.fromAsset('shaders/shimmer.frag')`.

``** (conceptual skeleton)**

```glsl
// uniform: u_time (0..1), u_baseColor, u_highlightColor, u_direction
precision mediump float;
varying vec2 v_texCoord;
uniform float u_time;
uniform vec4 u_base;
uniform vec4 u_highlight;
uniform int  u_vertical; // 0 horiz, 1 vert

void main() {
  float t = u_time;                    // animated 0..1
  float coord = u_vertical == 1 ? v_texCoord.y : v_texCoord.x;
  float band = smoothstep(t-0.15, t, coord) - smoothstep(t, t+0.15, coord);
  vec4 color = mix(u_base, u_highlight, band);
  gl_FragColor = color;
}
```

### 4.2 Dart Wrapper

- A `ShimmerShader` class manages program, uniforms, and `Ticker`.
- Use `CustomPainter` to draw a rect with the shader; fallback to gradient + `ShaderMask` if shader unavailable.

### 4.3 Performance Tips

- Reuse the same `FragmentProgram` and `Shader` across frames.
- Drive animation with a single `Ticker` per subtree (not per primitive).
- Avoid `setState` storms; use `Listenable` + `AnimatedBuilder` at the loader boundary.
- Clip once at container level (rounded rect) to reduce overdraw.

---

## 5) Example Usage

```dart
SkeletonTheme(
  data: SkeletonThemeData.dark(),
  child: SkeletonLoader(
    shimmer: true,
    duration: const Duration(milliseconds: 800),
    child: ListView.separated(
      itemCount: 10,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) => const SkeletonListTile(
        hasLeading: true,
        titleLines: 1,
        hasTrailing: false,
      ),
    ),
  ),
)
```

---

## 6) Performance & DevTools Checklist

- **Frame Budget:** keep paint < 4 ms on mid‑range devices; target 60/120 fps.
- **Jank Watch:** record with `Performance Overlay` + DevTools Frame Analysis.
- **Overdraw:** visualize via `debugPaintLayerBordersEnabled` / `debugProfilePaintsEnabled`.
- **Allocation:** precreate shaders, avoid per‑frame object churn.
- **Rasters:** turn off shadows by default; let theme enable if needed.
- **A/B Test:** compare against top skeleton packages; capture screenshots + numbers.

---

## 7) Testing Strategy

- **Unit:** theme merging, parameter validation, math helpers.
- **Widget:** loader enable/disable, direction switch, density scaling.
- **Golden:** primitives, presets, dark/light themes (CI stabilized with `--skia` image.
- **Perf smoke:** pump 200 items list; ensure no dropped frames within N frames locally.

```bash
flutter test --coverage
flutter test --update-goldens   # when intended
```

---

## 8) CI & Quality Gates

- GitHub Actions workflow:
  - `dart format --set-exit-if-changed .`
  - `flutter analyze`
  - `flutter test`
  - Golden tests with image cache.
  - Size check: ensure example app APK size delta < threshold.
- Code owners + PR template.

---

## 9) Pubspec & Assets (minimal)

```yaml
name: flutter_animated_skeleton
version: 0.1.0
description: Impeller‑optimized skeleton/shimmer loader with presets and themes.
repository: https://github.com/<you>/flutter_animated_skeleton
issue_tracker: https://github.com/<you>/flutter_animated_skeleton/issues
homepage: https://github.com/<you>/flutter_animated_skeleton

environment:
  sdk: ">=3.3.0 <4.0.0"
  flutter: ">=3.22.0"  # ensure Impeller‑capable

dependencies:
  flutter:
    sdk: flutter
  meta: ^1.12.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0

flutter:
  assets:
    - assets/shaders/shimmer.frag
```

---

## 10) Docs & Example App

- **README:** quick start, API table, screenshots/gifs, perf table.
- **Example app pages:**
  - Primitives playground
  - Presets gallery
  - Lists & Grids
  - Theme tuner (colors, density, durations)
  - Perf demo (toggle item count, fps overlay)

---

## 11) Publishing Steps (pub.dev)

1. `dart pub publish --dry-run` — fix hints.
2. Ensure **README**, **CHANGELOG**, **LICENSE**, **example/** exist.
3. Add **topics**: `skeleton, loading, shimmer, impeller, performance`.
4. Add screenshots under `example/` and reference in README.
5. `dart pub publish` — follow prompts.

**Pub points boosters:**

- 100% `dart analyze` clean.
- Consistent formatting.
- API docs (triple‑slash) for public symbols.
- CI badge + code coverage badge.

---

## 12) Benchmark Plan

- Devices: low‑end Android (2–3 GB RAM), mid‑range Android, iPhone 11/12.
- Scenarios: 50/100/200 list items; shimmer on/off; vertical vs horizontal.
- Metrics: average frame build/paint times, % dropped frames, memory peak.
- Document results in README with a simple table.

---

## 13) Roadmap

- **v0.2.0**: skeleton layout **auto‑mapper** (`Skeleton.from(Widget)`) best‑effort.
- **v0.3.0**: image placeholders with aspect‑aware blurhash.
- **v0.4.0**: **state‑driven** loader (listen to `ValueListenable`/`Stream` to auto‑hide).
