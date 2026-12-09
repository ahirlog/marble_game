import '../../features/game/domain/game_config.dart';

abstract final class Routes {
  static const home = '/';
  static const game = '/game';
  static const settings = '/settings';
  static const stats = '/stats';
  static const howToPlay = '/how-to-play';

  static String newGame(
    GameMode mode, {
    AiDifficulty? difficulty,
    bool? playFirst,
  }) => Uri(
    path: game,
    queryParameters: <String, String>{
      'mode': mode.name,
      'difficulty': ?difficulty?.name,
      if (playFirst != null) 'first': playFirst ? '1' : '0',
    },
  ).toString();

  static String resumeGame() => Uri(
    path: game,
    queryParameters: <String, String>{'resume': '1'},
  ).toString();
}

/// Parsed `/game` query parameters.
class GameRouteArgs {
  const GameRouteArgs({
    this.resume = false,
    this.mode = GameMode.pvp,
    this.difficulty,
    this.playFirst,
  });

  factory GameRouteArgs.fromQuery(Map<String, String> q) => GameRouteArgs(
    resume: q['resume'] == '1',
    mode: GameMode.values.asNameMap()[q['mode']] ?? GameMode.pvp,
    difficulty: AiDifficulty.values.asNameMap()[q['difficulty']],
    playFirst: switch (q['first']) {
      '1' => true,
      '0' => false,
      _ => null,
    },
  );

  final bool resume;
  final GameMode mode;
  final AiDifficulty? difficulty;
  final bool? playFirst;
}
