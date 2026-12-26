## Alert Info

An animated alert info to replace the default snackbar.

![Preview](example/assets/alert_info_screen.gif)

## Installation

Add `alert_info` to your `pubspec.yaml` as a dependency

```yaml
dependencies:
  alert_info: ^1.0.1
```

Requires Flutter 3.44 or later. The alert uses the theme colors of apps using either
`package:material_ui` or `package:flutter/material.dart`.

## Usage

Import the package

```dart
import 'package:alert_info/alert_info.dart';
```

To display an alert

```dart
AlertInfo.show(
    context: context,
    text: 'Message to be displayed',
);
```

### TypeInfo (Optional)

Different type of alert to change the icon and color

- TypeInfo.info
- TypeInfo.success
- TypeInfo.warning
- TypeInfo.error

to change the type of alert use `typeInfo` param

```dart
AlertInfo.show(
    context: context,
    text: 'Message to be displayed',
    typeInfo: TypeInfo.success,
);
```

|         | Light theme                                        | Dark theme                                        |
| ------- | -------------------------------------------------- | ------------------------------------------------- |
| info    | ![Preview](example/assets/alert_info_light.png)    | ![Preview](example/assets/alert_info_dark.png)    |
| success | ![Preview](example/assets/alert_success_light.png) | ![Preview](example/assets/alert_success_dark.png) |
| warning | ![Preview](example/assets/alert_warning_light.png) | ![Preview](example/assets/alert_warning_dark.png) |
| error   | ![Preview](example/assets/alert_error_light.png)   | ![Preview](example/assets/alert_error_dark.png)   |

or change the icon by passing the `icon` as IconData

```dart
AlertInfo.show(
    context: context,
    text: 'Message to be displayed',
    icon: Icons.person,
);
```

to change the icon color use `iconColor`

```dart
AlertInfo.show(
    context: context,
    text: 'Message to be displayed',
    icon: Icons.person,
    iconColor: Colors.amber,
);
```

### Alert position and padding (Optional)

by default the alert appears from the top, to display the alert from the bottom set the `position` param to `MessagePosition.bottom`

```dart
AlertInfo.show(
    context: context,
    text: 'Message to be displayed',
    position: MessagePosition.bottom,
);
```

the `padding` param is used to indicate the exact padding from top if the alert is `MessagePosition.top` or bottom padding if is `MessagePosition.bottom`

### Alert with Action (Optional)

To add action use `action` as string and `actionCallback` as function

```dart
AlertInfo.show(
    context: context,
    text: 'Message to be displayed',
    action: 'Cancel',
    actionCallback: () {
        //Handle action on callback
    },
);
```

### Decoration (Optional)

The default colors are the inverse colors of the app `ColorScheme`, like the Flutter `SnackBar`:
the alert is dark in a light theme and light in a dark theme.

- `backgroundColor` : to change the background color of the alert, by default `ColorScheme.inverseSurface`.
- `textColor` : the text color of the message, by default `ColorScheme.onInverseSurface`.
- `actionColor` : the text color of the action, by default `ColorScheme.inversePrimary`.

### Duration and dismiss (Optional)

`duration` : how long the alert is displayed, in seconds, by default 3 seconds

to dismiss the alert, swipe it horizontally.

## Contributing

Pull requests are welcome. For major changes, please open an issue first
to discuss what you would like to change.

## License

[MIT](https://choosealicense.com/licenses/mit/)
