import 'package:flutter_test/flutter_test.dart';
import 'package:marble_game/features/game/domain/board.dart';
import 'package:marble_game/features/game/domain/marble.dart';
import 'package:marble_game/features/game/domain/player.dart';
import 'package:marble_game/features/game/domain/position.dart';
import 'package:marble_game/features/game/domain/rotation.dart';

void main() {
  group('RingRotation 4x4', () {
    // Expected counterclockwise mapping (from -> to), as specified in the plan.
    const expected = <(Position, Position)>[
      // Outer ring.
      (Position(0, 1), Position(0, 0)),
      (Position(0, 2), Position(0, 1)),
      (Position(0, 3), Position(0, 2)),
      (Position(0, 0), Position(1, 0)),
      (Position(1, 0), Position(2, 0)),
      (Position(2, 0), Position(3, 0)),
      (Position(3, 0), Position(3, 1)),
      (Position(3, 1), Position(3, 2)),
      (Position(3, 2), Position(3, 3)),
      (Position(3, 3), Position(2, 3)),
      (Position(2, 3), Position(1, 3)),
      (Position(1, 3), Position(0, 3)),
      // Inner ring.
      (Position(1, 1), Position(2, 1)),
      (Position(2, 1), Position(2, 2)),
      (Position(2, 2), Position(1, 2)),
      (Position(1, 2), Position(1, 1)),
    ];

    for (final (from, to) in expected) {
      test('${from.label} moves to ${to.label}', () {
        const marble = Marble(id: 7, owner: Player.one);
        final board = Board.empty().place(from, marble).rotated();
        expect(board.at(to), marble);
        expect(board.marbles.length, 1);
      });
    }

    test('destinations form a permutation', () {
      final dest = RingRotation.ccwDestinations(4);
      expect(dest.toSet().length, 16);
    });

    test('outer marble returns home after 12 rotations', () {
      const home = Position(0, 2);
      var board = Board.empty().place(
        home,
        const Marble(id: 1, owner: Player.two),
      );
      for (var i = 0; i < 12; i++) {
        board = board.rotated();
        if (i < 11) expect(board.isEmptyAt(home), isTrue);
      }
      expect(board.isEmptyAt(home), isFalse);
    });

    test('inner marble returns home after 4 rotations', () {
      const home = Position(1, 1);
      var board = Board.empty().place(
        home,
        const Marble(id: 1, owner: Player.one),
      );
      for (var i = 0; i < 4; i++) {
        board = board.rotated();
      }
      expect(board.isEmptyAt(home), isFalse);
    });

    test('rotation keeps marble identities', () {
      final board = Board.fromAscii(<String>['12..', '.21.', '..12', '2..1']);
      final rotated = board.rotated();
      expect(
        rotated.marbles.map((e) => e.$2.id).toSet(),
        board.marbles.map((e) => e.$2.id).toSet(),
      );
    });
  });

  test('odd board keeps centre fixed', () {
    final dest = RingRotation.ccwDestinations(5);
    expect(dest[12], 12);
    expect(dest.toSet().length, 25);
  });
}
