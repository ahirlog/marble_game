# Marble Game

A two-player strategy game for Flutter. Place a marble, watch both rings of the board turn counterclockwise, and be the first to own four in a line.

Runs on Android, iOS and the web. Play a friend on one device or take on the CPU at three difficulty levels.

## Rules

The board is 4×4. Player 1 moves first.

1. **Place.** On your turn, tap any empty cell.
2. **Rotate.** After every placement, every marble moves one cell counterclockwise along its ring. The outer ring has 12 cells and the inner ring has 4:

   Each arrow shows where the marble on that cell goes next:

   ```
   outer ring              inner ring
   ↓ ← ← ←                 . . . .
   ↓ . . ↑                 . ↓ ← .
   ↓ . . ↑                 . → ↑ .
   → → → ↑                 . . . .
   ```

3. **Check.** Lines are checked *after* the rotation:
   - Only you have four in a row, column or diagonal: you win.
   - Only your opponent has one (the spin completed it): **they** win.
   - Both players have one: draw.
   - The board is full and nobody has a line: draw.
4. **Timer.** Each turn is timed (5–20 s, or off). When time runs out you either lose the turn or a random move is played for you, depending on Settings.

## Features

- **Game modes:** local two-player, or vs CPU on Easy, Medium or Hard.
- **Animations:** marbles drop in, every marble slides along its ring on each rotation, a countdown ring around the active player, a glowing winning line, and confetti.
- **During a game:** undo, a move history, pause (automatic when the app goes to the background), and autosave with Continue from the home screen.
- **Settings:** theme, marble colours, timer length, what happens on timeout, sound, vibration, reduced motion.
- **Statistics:** results per mode and difficulty, streaks, fastest win.
- **Accessibility:** screen-reader labels on every cell, spoken turn and result announcements, and the reduce-motion setting.

## Architecture

The code is organized by feature, then by layer. The domain layer is pure Dart, so the rules and the AI can be tested without Flutter.

```
lib/
  main.dart, app.dart           bootstrap, MaterialApp.router, themes, l10n
  core/
    constants/  router/  theme/  services/  utils/  widgets/
  features/
    game/
      domain/        Board, rotation, win detection, GameEngine, models
      domain/ai/     RandomAi, HeuristicAi, MinimaxAi (negamax + alpha-beta)
      data/          SavedGameRepository
      application/   GameController (Riverpod Notifier), GameState, timings
      presentation/  GameScreen, BoardCanvas, painters, sheets, overlays
    home/  settings/  stats/  tutorial/
  l10n/app_en.arb               every user-facing string
```

Key decisions:

- **State management:** Riverpod 3 `Notifier`s holding immutable `freezed` state.
- **`GameController`:**
  - **Turn phases:** it runs each turn through `placing → rotating → next turn`, waiting for the animation durations from `gameTimingsProvider`.
  - **Timer:** the turn timer is a deadline plus a single `Timer`, so the board never rebuilds every second.
  - **Cancelling stale work:** an epoch counter discards async work left over after an undo, a restart or leaving the screen.
- **Rotation animation:** every marble has a stable id. `BoardCanvas` keys an `AnimatedPositioned` by that id, so when the board changes to its rotated version, each marble slides to its new cell.
- **AI:** works on a compact integer board and runs through `compute()` on a background isolate. On the web, `compute()` runs on the main thread instead.
- **Side effects:** sound, haptics and storage sit behind small interfaces (`GameEffects`, `KeyValueStore`, `AiRunner`) that tests replace with fakes.
- **Material library:** the UI uses `package:material_ui`, the standalone Material library that go_router and animations now depend on.

## Getting started

```sh
flutter pub get
flutter run                     # or: flutter run -d chrome
```

Requires Flutter 3.47 / Dart 3.13 or newer.

### Development

```sh
dart run build_runner build     # regenerate *.freezed.dart / *.g.dart
flutter gen-l10n                # regenerate lib/l10n/generated
dart format lib test
flutter analyze
flutter test
```

Generated files are committed so the app builds right after a clone.

### Assets

| Asset | Source | Regenerate |
|---|---|---|
| `assets/audio/*.wav` | Synthesized, license-free | `python3 tool/generate_sfx.py` |
| `assets/branding/*.png` | App icon and splash logo | `python3 tool/generate_icon.py` (needs Pillow), then `dart run flutter_launcher_icons` and `dart run flutter_native_splash:create` |
| `assets/fonts/` | Fredoka and Nunito, SIL Open Font License | n/a |

## Testing

The 82 tests cover:

- **Domain:** the counterclockwise mapping for every cell, every win line, an opponent win caused by the rotation, both kinds of draw, and JSON round trips.
- **AI:** the search board matches the real engine over random playouts; Medium takes a win when one exists; Hard beats Easy.
- **Controller:** run in fake time. Turn phases, timeouts, pause and resume, CPU replies, undo, autosave, stats, and restarting mid-animation.
- **Widgets:** navigation, placing a marble, rejected taps, undo, the result sheet and rematch, pause, a game against the CPU, settings that persist, and the stats screen.
