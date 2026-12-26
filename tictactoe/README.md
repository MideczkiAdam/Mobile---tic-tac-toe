# Tic-Tac-Toe

A beginner-friendly Flutter Tic-Tac-Toe game for Android and iOS. It supports
two local players and a single-player mode with a simple computer opponent.

## Run the app

Install the latest stable Flutter SDK and an Android or iOS toolchain, then run:

```bash
flutter pub get
flutter run
```

Run the checks with `flutter analyze` and `flutter test`.

## Project structure

- `lib/main.dart` creates the Material 3 app and launches the game screen.
- `lib/game_logic.dart` contains players, win/draw detection, and the computer strategy.
- `lib/game_screen.dart` contains the responsive StatefulWidget UI and in-memory score.
- `test/game_logic_test.dart` tests winning lines and draw detection.
