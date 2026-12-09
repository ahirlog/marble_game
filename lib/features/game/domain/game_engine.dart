import 'package:meta/meta.dart';

import 'board.dart';
import 'game_outcome.dart';
import 'game_snapshot.dart';
import 'marble.dart';
import 'player.dart';
import 'position.dart';
import 'win_detector.dart';

/// Result of one placement: the board right after the marble lands, the board
/// after the rings rotate, and the resulting outcome.
@immutable
final class MoveResult {
  const MoveResult({
    required this.marble,
    required this.position,
    required this.afterPlace,
    required this.afterRotate,
    required this.outcome,
    required this.next,
  });

  final Marble marble;
  final Position position;
  final Board afterPlace;
  final Board afterRotate;
  final GameOutcome outcome;

  /// State for the following turn. When [outcome] is over, the current player
  /// is left unchanged.
  final GameSnapshot next;
}

/// Pure game rules. No timers, no UI, no randomness.
abstract final class GameEngine {
  static bool canPlace(GameSnapshot s, Position p) =>
      p.isInside(s.board.size) && s.board.isEmptyAt(p);

  /// Places a marble for the current player on [p], rotates the rings and
  /// evaluates the outcome.
  static MoveResult applyMove(GameSnapshot s, Position p) {
    final mover = s.currentPlayer;
    final marble = Marble(id: s.nextMarbleId, owner: mover);
    final afterPlace = s.board.place(p, marble);
    final afterRotate = afterPlace.rotated();
    final outcome = evaluate(afterRotate, mover: mover);
    return MoveResult(
      marble: marble,
      position: p,
      afterPlace: afterPlace,
      afterRotate: afterRotate,
      outcome: outcome,
      next: s.copyWith(
        board: afterRotate,
        currentPlayer: outcome.isOver ? mover : mover.opponent,
        nextMarbleId: s.nextMarbleId + 1,
        turn: s.turn + 1,
      ),
    );
  }

  /// The current player loses the turn without placing or rotating.
  static GameSnapshot skipTurn(GameSnapshot s) =>
      s.copyWith(currentPlayer: s.currentPlayer.opponent, turn: s.turn + 1);

  /// Outcome of [board] after [mover]'s turn.
  ///
  /// - only the mover aligned: mover wins
  /// - only the opponent aligned (the rotation completed their line): opponent wins
  /// - both aligned: draw
  /// - nobody aligned and the board is full: draw
  static GameOutcome evaluate(Board board, {required Player mover}) {
    final moverLines = WinDetector.linesFor(board, mover);
    final opponentLines = WinDetector.linesFor(board, mover.opponent);
    if (moverLines.isNotEmpty && opponentLines.isNotEmpty) {
      return const GameOutcome.draw(reason: DrawReason.bothAligned);
    }
    if (moverLines.isNotEmpty) {
      return GameOutcome.win(winner: mover, lines: moverLines);
    }
    if (opponentLines.isNotEmpty) {
      return GameOutcome.win(winner: mover.opponent, lines: opponentLines);
    }
    if (board.isFull) {
      return const GameOutcome.draw(reason: DrawReason.boardFull);
    }
    return const GameOutcome.ongoing();
  }
}
