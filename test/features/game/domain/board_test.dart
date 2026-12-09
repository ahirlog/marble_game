import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/features/game/domain/board.dart';
import 'package:marble_game/features/game/domain/marble.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/game/domain/position.dart';

void main() {
  test('empty board has 16 empty cells', () {
    final board = Board.empty();
    expect(board.emptyPositions.length, 16);
    expect(board.isEmpty, isTrue);
    expect(board.isFull, isFalse);
  });

  test('place puts marble and does not mutate original', () {
    final board = Board.empty();
    const m = Marble(id: 0, owner: Player.one);
    final next = board.place(const Position(2, 1), m);
    expect(next.at(const Position(2, 1)), m);
    expect(board.isEmptyAt(const Position(2, 1)), isTrue);
  });

  test('place on occupied cell throws', () {
    final board = Board.fromAscii(<String>['1...', '....', '....', '....']);
    expect(
      () => board.place(
        const Position(0, 0),
        const Marble(id: 9, owner: Player.two),
      ),
      throwsStateError,
    );
  });

  test('place outside board throws', () {
    expect(
      () => Board.empty().place(
        const Position(4, 0),
        const Marble(id: 0, owner: Player.one),
      ),
      throwsRangeError,
    );
  });

  test('ascii round trip', () {
    const rows = <String>['12..', '.21.', '..12', '2..1'];
    expect(Board.fromAscii(rows).toAscii(), rows);
  });

  test('json round trip keeps ids', () {
    final board = Board.fromAscii(<String>['12..', '.21.', '..12', '2..1']);
    expect(Board.fromJson(board.toJson()), board);
  });

  test('countOf and isFull', () {
    final board = Board.fromAscii(<String>['1212', '2121', '1212', '2121']);
    expect(board.isFull, isTrue);
    expect(board.countOf(Player.one), 8);
  });

  test('position labels', () {
    expect(const Position(0, 0).label, 'A1');
    expect(const Position(3, 2).label, 'C4');
    expect(Position.fromIndex(6), const Position(1, 2));
  });
}
