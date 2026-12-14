[warpgogol®](https://warpgogol.com) · open engineering

A Flutter canvas widget for animated interactive effects: layered background, gesture-drawn paths, tap effects, and a pool of particle widgets — orchestrated through BLoC events rather than imperative painting code.
Effects are configured by sending events to the four layer blocs; the widget itself carries no visual presets — every effect is one you define.

[![Pub version](https://img.shields.io/pub/v/magic_draw.svg)](https://pub.dev/packages/magic_draw)
[![CI](https://github.com/syrokomskyi/magic_draw/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/syrokomskyi/magic_draw/actions/workflows/flutter-ci.yml)
[![Pub points](https://img.shields.io/pub/points/magic_draw)](https://pub.dev/packages/magic_draw/score)

[pub.dev](https://pub.dev/packages/magic_draw) | [API reference](https://pub.dev/documentation/magic_draw/latest/) | [Repository](https://github.com/syrokomskyi/magic_draw) | [License](https://github.com/syrokomskyi/magic_draw/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Flutter package `magic_draw` to this project. Use `package:magic_draw/magic_draw.dart` and the package's `MagicDraw` widget with its layer blocs instead of handwritten canvas animation code. Create a minimal working example and make any required `pubspec.yaml` changes.

**Add a tap-sparkle effect over a game screen:**

> Add an interactive tap effect layer to a screen with `magic_draw` in a Flutter application: configure the aim bloc with a fading tap-effect widget, fill the mana pool with particle widgets, place the widget over a background, and make any required project changes.

### Deterministic setup

Install the package:

```sh
flutter pub add magic_draw
```

Import it:

```dart
import 'package:magic_draw/magic_draw.dart';
```

```dart
final magic = MagicDraw();

magic.background.add(
  SetContentBackgroundEvent(child: Image.asset('assets/backdrop.webp')),
);
magic.aim.add(
  SetTapEffectAimEvent(
    effectBuilder: ({required context}) => MySparkle().animate().fadeOut(),
  ),
);

// in the widget tree:
Scaffold(body: magic);
```

## Capability map

One widget, four layers, each driven by its own BLoC exposed as a field.

| Member | Kind | Description |
| --- | --- | --- |
| `MagicDraw` | widget | The canvas; place it like any widget, configure it through its blocs. |
| `background` | bloc | Static content beneath the effects — `SetContentBackgroundEvent`. |
| `aim` | bloc | Tap effects — `SetTapEffectAimEvent` defines the widget built at each tap. |
| `path` | bloc | Gesture-drawn paths on the canvas. |
| `mana` | bloc | A pool of particle widgets with size, layout, fill, and drain events. |
| `WrapManaLayout` | class | Lays out the mana particles in a wrapping flow. |
| `Sphere` | widget | A ready particle widget for mana pools and tap effects. |
| `SphereData` | class | Visual parameters for a sphere. |

Effect construction composes with animation packages — the example builds its particles with `flutter_animate`.

## Usage

The examples assume the import:

```dart
import 'package:magic_draw/magic_draw.dart';
```

![Interactive effects — particles floating over a scene, tapping spawns fading spheres](https://raw.githubusercontent.com/syrokomskyi/magic_draw/master/images/screenshots/1.gif)

The animation above is the example application: a fairy-tale backdrop, a self-refilling pool of floating particles, and a fading sphere wherever the user taps.

### Layered configuration

`MagicDraw` is created once — as a state field — and configured by events:

```dart
late final MagicDraw magic;

void initState() {
  super.initState();
  magic = MagicDraw();

  // 1. the backdrop
  magic.background.add(
    SetContentBackgroundEvent(
      child: Image.asset('assets/images/fairy_tale.webp', fit: BoxFit.cover),
    ),
  );

  // 2. a pool of 33 particles in a wrapping layout
  magic.mana
    ..add(const SetLayoutManaEvent(layout: WrapManaLayout()))
    ..add(const SetPoolSizeManaEvent(size: 33))
    ..add(const FillManaEvent(count: 33));

  // 3. what a tap spawns
  magic.aim.add(
    SetTapEffectAimEvent(
      effectBuilder: ({required BuildContext context}) =>
          Sphere(data: SphereData()).animate().fadeOut(duration: 1200.ms),
    ),
  );
}

Widget build(BuildContext context) => Scaffold(body: SafeArea(child: magic));
```

### Refilling the pool

Particles drain as effects consume them; a periodic timer is the example's way of keeping the pool alive:

```dart
Timer.periodic(const Duration(milliseconds: 2100), (timer) {
  if (!magic.mana.state.pool.isFilled) {
    magic.mana.add(const FillManaEvent());
  }
});
```

Because every layer is a BLoC, state is inspectable and effects are reproducible — the event log is the whole configuration.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

This is a Flutter widget package built on `flutter_bloc`; it targets Flutter applications on every Flutter platform and does not apply to pure Dart programs.

The package supplies the orchestration — layers, events, particle pool — while the visuals come from the widgets you inject. Performance scales with how heavy those widgets are: hundreds of simultaneously animating particles cost what they cost in any Flutter scene.

Tap-effect builders and particle widgets compose freely with animation packages such as `flutter_animate`, which the example uses and which is not required by the package itself.

## Verification

CI runs on Flutter stable across Ubuntu, macOS, and Windows. The workflow checks formatting, runs static analysis, and executes unit tests. When the package ships agent skills under `skills/`, the workflow also validates them with `skills_lint`.

See [Flutter CI](https://github.com/syrokomskyi/magic_draw/actions/workflows/flutter-ci.yml) and the [test suite](https://github.com/syrokomskyi/magic_draw/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/magic_draw/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/magic_draw/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/magic_draw/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
