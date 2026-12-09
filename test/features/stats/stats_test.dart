import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/features/game/domain/game_config.dart';
import 'package:marble_game/features/game/domain/game_outcome.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/stats/domain/game_stats.dart';

import '../../helpers/pump_app.dart';

void main() {
  const win1 = GameOutcome.win(winner: Player.one, lines: <List<Never>>[]);
  const win2 = GameOutcome.win(winner: Player.two, lines: <List<Never>>[]);
  const draw = GameOutcome.draw(reason: DrawReason.boardFull);
  const cpu = GameConfig(mode: GameMode.vsCpu, difficulty: AiDifficulty.hard);

  test('PvP results', () {
    final s = const GameStats()
        .record(const GameConfig(), win1, turns: 9)
        .record(const GameConfig(), win2, turns: 9)
        .record(const GameConfig(), draw, turns: 16);
    expect(
      s.pvp,
      const PvpStats(games: 3, playerOneWins: 1, playerTwoWins: 1, draws: 1),
    );
  });

  test('CPU streaks, losses and fastest win', () {
    final s = const GameStats()
        .record(cpu, win1, turns: 11)
        .record(cpu, win1, turns: 7)
        .record(cpu, win2, turns: 9)
        .record(cpu, win1, turns: 13);
    final hard = s.cpuFor(AiDifficulty.hard);
    expect(hard.wins, 3);
    expect(hard.losses, 1);
    expect(hard.currentStreak, 1);
    expect(hard.bestStreak, 2);
    expect(hard.fastestWinTurns, 7);
    expect(hard.winRate, 0.75);
    expect(s.cpuFor(AiDifficulty.easy).games, 0);
    expect(s.totalGames, 4);
  });

  test('ongoing outcome is ignored', () {
    expect(
      const GameStats().record(cpu, const GameOutcome.ongoing(), turns: 1),
      const GameStats(),
    );
  });

  test('json round trip', () {
    final s = const GameStats().record(cpu, win1, turns: 5);
    expect(GameStats.fromJson(s.toJson()), s);
  });

  testWidgets('stats screen shows empty state', (tester) async {
    await pumpMarbleApp(tester, location: '/stats');
    expect(find.text('No games yet. Go play!'), findsOneWidget);
    expect(find.text('vs Friend'), findsOneWidget);
  });
}
