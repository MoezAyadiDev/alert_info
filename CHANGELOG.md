## 1.0.1

- Fix: the default colors ignored the app `ColorScheme`. The alert now uses `inverseSurface` for the background, `onInverseSurface` for the text and `inversePrimary` for the action, in light and dark themes. The default colors may change slightly; `backgroundColor`, `textColor` and `actionColor` still override them.

## 1.0.0

- **Breaking**: requires Flutter 3.44 / Dart 3.12 or later.
- **Breaking**: `actionCallback` is now a `VoidCallback?` instead of a `Function?`.
- **Breaking**: remove the global `overlayState` variable, which was exposed by mistake.
- Update: migrate from the deprecated `package:flutter/material.dart` to `package:material_ui`. The theme of apps that still use `package:flutter/material.dart` is still followed.
- Fix: `actionColor` was ignored.
- Fix: the alert is now removed from the overlay once its duration has elapsed.
- Fix: long messages no longer overflow screens narrower than 400 pixels.
- Fix: the alert is displayed in the overlay of the given context instead of the first overlay ever used.
- Fix: alerts displayed in the same frame no longer stay stacked.
- Fix: cancel the pending timer when the alert is disposed.
- Doc: fix the installation instructions, the default icon colors and typos.

## 0.0.8

- Fix warning `formatting issues`.

## 0.0.7

- Update: Dart SDK
- Fix warning `Missing type annotation`.

## 0.0.6

- Fix: unmounted OverlayState

## 0.0.5

- Update: Pub.dev format

## 0.0.4

- Update: update dart sdk 3.8.1

## 0.0.3

- Update: update dart sdk
- update: change withOpacity to withValue

## 0.0.2

- Doc: update documentation

## 0.0.1

- Feat: Initial release
