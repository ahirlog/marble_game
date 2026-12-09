# Changelog

## 2.0.0

Full rewrite.

### Fixed
- Rings rotated clockwise on screen while the rules say counterclockwise; the inner 2x2 ring never moved. Both rings now shift one step counterclockwise.
- A line completed by the rotation for the *opponent* was credited to the player who moved.
- Both players aligned at once, and a full board, had no outcome (the timer looped forever). Both are now draws.
- Turn timer rebuilt the whole screen every second and was never cancelled.
- Winner text was rendered twice.
- Default counter test that always failed.

### Added
- Play vs CPU: easy (random), medium (two-ply heuristic), hard (negamax with alpha-beta and a transposition table, run off the UI thread).
- Animations: marble drop-in with squash, every marble sliding along its ring during rotation, ring guide pulse, winning-line stroke, marble glow, confetti, countdown ring, hover preview, shake on invalid taps, page transitions.
- Undo (one move, or your move plus the CPU reply), move history, pause (also on app background), keyboard shortcuts.
- Autosave and Continue from the home screen.
- Settings: theme, marble colours, turn timer, timeout behaviour, sound, vibration, reduce motion.
- Statistics per mode and difficulty with streaks and fastest win.
- Sound effects (generated, license-free) and haptics.
- How-to-play screen with live board demos.
- Light and dark themes, bundled fonts, app icon and native splash.
- Accessibility labels for every cell, live announcements of turns and results.

### Changed
- Provider replaced with Riverpod 3; feature-first layered structure.
- Platform folders regenerated for current Flutter (Kotlin DSL, Java 17).
