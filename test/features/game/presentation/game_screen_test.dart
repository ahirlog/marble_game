import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/core/services/game_effects.dart';
import 'package:marble_game/features/game/domain/board.dart';
import 'package:marble_game/features/game/domain/game_config.dart';
import 'package:marble_game/features/game/domain/game_snapshot.dart';
import 'package:marble_game/features/game/domain/history_entry.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/game/domain/saved_game.dart';
import 'package:marble_game/features/game/presentation/widgets/result_sheet.dart';
import 'package:marble_game/features/stats/application/stats_controller.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('home navigates to a PvP game', (tester) async {
    await pumpMarbleApp(tester);
    expect(find.text('Marble Game'), findsOneWidget);
    expect(find.text('Continue'), findsNothing);

    await tester.tap(find.text('Play vs Friend'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text("Player 1's turn"), findsOneWidget);
    expect(find.bySemanticsLabel('Row 1, column 1, empty'), findsOneWidget);
  });

  testWidgets('tapping a cell places a marble that rotates CCW', (
    tester,
  ) async {
    final effects = RecordingEffects();
    await pumpMarbleApp(tester, location: '/game?mode=pvp', effects: effects);

    await tester.tap(find.bySemanticsLabel('Row 1, column 1, empty'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // (0,0) moves down the left side to (1,0).
    expect(
      find.bySemanticsLabel("Row 2, column 1, Player 1's marble"),
      findsOneWidget,
    );
    expect(find.text("Player 2's turn"), findsOneWidget);
    expect(effects.emitted, contains(GameEffect.place));

    // Occupied cell is rejected.
    await tester.tap(
      find.bySemanticsLabel("Row 2, column 1, Player 1's marble"),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(effects.emitted.last, GameEffect.invalid);
    expect(find.text("Player 2's turn"), findsOneWidget);
  });

  testWidgets('undo button takes the move back', (tester) async {
    await pumpMarbleApp(tester, location: '/game?mode=pvp');
    await tester.tap(find.bySemanticsLabel('Row 3, column 3, empty'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text("Player 2's turn"), findsOneWidget);

    await tester.tap(find.byTooltip('Undo'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text("Player 1's turn"), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('marble')), findsNothing);
  });

  testWidgets('winning shows the result sheet and records stats', (
    tester,
  ) async {
    final saved = SavedGame(
      config: const GameConfig(),
      snapshot: GameSnapshot(
        board: Board.fromAscii(<String>['.1..', '1...', '1...', '.2.2']),
        nextMarbleId: 10,
        turn: 6,
      ),
      history: const <HistoryEntry>[
        HistoryEntry.skipped(turn: 5, player: Player.two),
      ],
    );
    final container = await pumpMarbleApp(
      tester,
      location: '/game?resume=1',
      store: storeWithSavedGame(saved),
    );

    await tester.tap(find.bySemanticsLabel('Row 1, column 1, empty'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(ResultSheet), findsOneWidget);
    expect(find.text('Player 1 wins!'), findsWidgets);
    expect(container.read(statsControllerProvider).pvp.playerOneWins, 1);

    await tester.tap(
      find.descendant(
        of: find.byType(ResultSheet),
        matching: find.text('Rematch'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ResultSheet), findsNothing);
    expect(find.text("Player 1's turn"), findsOneWidget);
  });

  testWidgets('pause overlay hides the board and resumes', (tester) async {
    await pumpMarbleApp(tester, location: '/game?mode=pvp');
    await tester.tap(find.byTooltip('Pause'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Resume'), findsOneWidget);

    await tester.tap(find.text('Resume'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Resume'), findsNothing);
  });

  testWidgets('vs CPU game shows the CPU reply', (tester) async {
    await pumpMarbleApp(tester, location: '/game?mode=vsCpu&difficulty=easy');
    expect(find.text('Your turn'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Row 3, column 3, empty'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Your turn'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp("CPU's marble")), findsOneWidget);
  });
}
