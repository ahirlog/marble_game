/// Board-level constants shared by the engine, AI and UI.
abstract final class GameConstants {
  /// Cells per side.
  static const int boardSize = 4;

  /// Marbles in a row needed to win.
  static const int winLength = 4;

  /// Selectable turn timer lengths in seconds. `null` disables the timer.
  static const List<int?> turnSecondOptions = <int?>[null, 5, 10, 15, 20];

  /// Default turn timer length in seconds.
  static const int defaultTurnSeconds = 10;

  /// Remaining seconds at which the countdown starts warning the player.
  static const int warningSeconds = 3;
}
