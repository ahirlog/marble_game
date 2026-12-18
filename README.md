# Marble Game

[![CI](https://github.com/ahirlog/marble_game/actions/workflows/ci.yaml/badge.svg?branch=main)](https://github.com/ahirlog/marble_game/actions/workflows/ci.yaml)

A strategy game on a 4×4 board that never stays still. Place a marble, watch every marble on the board shift one step counterclockwise, and be the first to line up four.

Play a friend on one device, or take on the CPU at three difficulty levels. Built with Flutter for Android, iOS and the web.

<p>
  <img src="docs/screenshots/home.png" width="24%" alt="Home screen with the Play vs Friend and Play vs CPU buttons">
  <img src="docs/screenshots/game.png" width="24%" alt="A game in progress, with blue and orange marbles on the 4×4 board">
  <img src="docs/screenshots/win.png" width="24%" alt="Player 1 wins with a glowing diagonal line and confetti">
  <img src="docs/screenshots/settings.png" width="24%" alt="Settings screen in the light theme">
</p>

## Gameplay

<p align="center">
  <a href="docs/media/gameplay.mp4"><img src="docs/media/gameplay.gif" width="320" alt="A two-player game from the home screen to a diagonal win for Player 1"></a>
</p>

<p align="center"><a href="docs/media/gameplay.mp4">Watch the full-quality video (MP4, 24 seconds)</a></p>

## How to play

Players take turns. On each turn:

1. **Place.** Tap any empty cell to drop one of your marbles.
2. **Rotate.** Every marble on the board, yours and your opponent's, moves one cell counterclockwise around its ring.
3. **Check.** Lines count only *after* the rotation, so plan for where your marbles will land.

The board has two rings. Each arrow shows where a marble on that cell moves next:

```
outer ring (12 cells)      inner ring (4 cells)

    ↓ ← ← ←                    . . . .
    ↓ . . ↑                    . ↓ ← .
    ↓ . . ↑                    . → ↑ .
    → → → ↑                    . . . .
```

A line is four of the same color in a row, a column or a diagonal.

| After the rotation | Result |
|---|---|
| Only you have a line | You win |
| Only your opponent has a line | Your opponent wins, even though it was your move |
| Both players have a line | Draw |
| The board is full and nobody has a line | Draw |

Turns are timed at 10 seconds by default. If time runs out, you lose the turn. In Settings you can change the limit, turn it off, or have a random move played for you instead.

### Keyboard shortcuts

| Key | Action |
|---|---|
| `Ctrl+Z` / `Cmd+Z` | Undo |
| `P` or `Esc` | Pause or resume |

## Features

- **CPU opponent:** Easy plays at random, Medium considers your next reply, and Hard searches several moves ahead.
- **Undo and move history:** take moves back, or review every move so far.
- **Autosave:** leave at any time and pick up from **Continue** on the home screen. The game pauses itself when the app goes to the background.
- **Statistics:** results for each mode and difficulty, win streaks and fastest win.
- **Customization:** light and dark themes, three marble color sets, turn timer, sound and vibration.
- **Accessibility:** screen-reader labels for every cell, spoken turn and result announcements, and a reduced-motion setting.

## Getting started

You need [Flutter](https://docs.flutter.dev/get-started/install) 3.47 or newer (Dart 3.13). The iOS app targets iOS 15 and later.

```sh
git clone https://github.com/ahirlog/marble_game.git
cd marble_game
flutter pub get
flutter run
```

To run in the browser, use `flutter run -d chrome`.

Generated code is committed, so there is no extra build step after cloning.

### Release builds

```sh
flutter build web --release
flutter build apk --release
flutter build ipa --release     # needs macOS, Xcode and a signing team
```

The Android release build is signed with the debug key. Set up your own signing config before publishing to a store.

## Architecture

The code is organized by feature, then by layer. The game rules and the AI are plain Dart with no Flutter UI code, so they can be tested on their own.

```
lib/
  main.dart, app.dart     startup, themes, routing, localization
  core/                   constants, router, theme, services, shared widgets
  features/
    game/
      domain/             board, rotation, win detection, rules engine
      domain/ai/          the three CPU strategies
      data/               saved game storage
      application/        GameController, GameState, animation timings
      presentation/       game screen, board, painters, sheets
    home/
    settings/
    stats/
    tutorial/             the How to play screen
  l10n/app_en.arb         all user-facing text
```

| Concern | Approach |
|---|---|
| State | [Riverpod](https://riverpod.dev) notifiers holding immutable [freezed](https://pub.dev/packages/freezed) models |
| Navigation | [go_router](https://pub.dev/packages/go_router) |
| Storage | `shared_preferences`, behind a `KeyValueStore` interface |
| Widgets | [`material_ui`](https://pub.dev/packages/material_ui), the standalone Material library. Import it instead of `package:flutter/material.dart` |

A few parts are worth knowing before you change them:

- **Turn flow.** `GameController` moves each turn through placing, rotating and then the next turn, waiting for each animation to finish. An epoch counter discards work left over from before an undo or restart.
- **Turn timer.** The timer is stored as a deadline rather than a ticking value, so the board does not rebuild every second.
- **Rotation animation.** Each marble keeps a stable id, which lets `BoardCanvas` slide it from its old cell to its new one.
- **Hard CPU.** It uses negamax with alpha-beta pruning and runs through `compute()`. That is a background isolate on mobile, but the main thread on the web.

## Development

| Task | Command |
|---|---|
| Run the tests | `flutter test` |
| Analyze | `flutter analyze --fatal-infos` |
| Format | `dart format lib test` |
| Regenerate `*.freezed.dart` and `*.g.dart` | `dart run build_runner build` |
| Regenerate localizations | `flutter gen-l10n` |

The tests cover the rules, the AI, the game controller (with simulated time) and the main screens. [CI](.github/workflows/ci.yaml) runs the tests, analyzer, format check and web build on pull requests and pushes to `main`. It also fails if generated code is out of date, so commit regenerated files with your change.

### Regenerating assets

| Asset | Command |
|---|---|
| Sound effects | `python3 tool/generate_sfx.py` |
| Icon and splash images | `python3 tool/generate_icon.py` (needs [Pillow](https://python-pillow.org)) |
| Platform launcher icons | `dart run flutter_launcher_icons` |
| Platform splash screens | `dart run flutter_native_splash:create` |

Run the icon script before the last two commands.

## Credits

- Fonts: [Fredoka](assets/fonts/OFL-Fredoka.txt) and [Nunito](assets/fonts/OFL-Nunito.txt), under the SIL Open Font License.
- Sound effects and artwork are generated by the scripts in [tool/](tool).

See the [changelog](CHANGELOG.md) for release history.
