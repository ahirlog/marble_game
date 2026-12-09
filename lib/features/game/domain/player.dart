/// One of the two sides in a match.
enum Player {
  one,
  two;

  Player get opponent => this == Player.one ? Player.two : Player.one;

  /// 1-based number, handy for labels ("Player 1").
  int get number => index + 1;
}
