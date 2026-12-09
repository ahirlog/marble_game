import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/marble_skins.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../settings/domain/app_settings.dart';
import '../../domain/board.dart';
import '../../domain/game_outcome.dart';
import '../../domain/player.dart';
import '../../domain/position.dart';
import 'board_geometry.dart';
import 'board_painter.dart';
import 'marble_painter.dart';
import 'marble_view.dart';
import 'win_line_painter.dart';

/// Presentational board: draws [board] and animates every change.
///
/// Marbles are keyed by their stable id inside [AnimatedPositioned]s, so when
/// the board switches to its rotated version every marble slides to its new
/// cell. Used by the game screen and the tutorial demos.
class BoardCanvas extends StatefulWidget {
  const BoardCanvas({
    required this.board,
    required this.skin,
    this.rotating = false,
    this.rotateDuration = const Duration(milliseconds: 480),
    this.dropDuration = const Duration(milliseconds: 260),
    this.lastMarbleId,
    this.outcome = const GameOutcome.ongoing(),
    this.interactive = false,
    this.currentPlayer,
    this.onCellTap,
    this.invalidTap,
    this.invalidTapCount = 0,
    this.playerName,
    this.reduceMotion = false,
    super.key,
  });

  final Board board;
  final MarbleSkin skin;

  /// True while the rings turn; triggers the ring highlight.
  final bool rotating;
  final Duration rotateDuration;
  final Duration dropDuration;
  final int? lastMarbleId;
  final GameOutcome outcome;
  final bool interactive;

  /// Whose ghost marble to preview on hover.
  final Player? currentPlayer;
  final ValueChanged<Position>? onCellTap;
  final Position? invalidTap;
  final int invalidTapCount;

  /// Name used in accessibility labels.
  final String Function(Player player)? playerName;
  final bool reduceMotion;

  @override
  State<BoardCanvas> createState() => _BoardCanvasState();
}

class _BoardCanvasState extends State<BoardCanvas>
    with TickerProviderStateMixin {
  late final AnimationController _ring;
  late final AnimationController _winLine;

  /// Ids on the board at the previous build. A marble not in this set is new
  /// and drops in. (Ids are reused after undo/restart, so a plain "seen" set
  /// would not work.) Marbles present on the first build do not animate.
  Set<int> _previousIds = <int>{};
  bool _firstBuild = true;

  @override
  void initState() {
    super.initState();
    _ring = AnimationController(vsync: this, duration: widget.rotateDuration);
    _winLine = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    if (widget.outcome is OutcomeWin) _winLine.value = 1;
  }

  @override
  void didUpdateWidget(BoardCanvas old) {
    super.didUpdateWidget(old);
    _ring.duration = widget.rotateDuration;
    final rotationStarted =
        widget.rotating && (!old.rotating || old.board != widget.board);
    if (rotationStarted && !widget.reduceMotion) {
      _ring.forward(from: 0);
    }
    final wasWin = old.outcome is OutcomeWin;
    final isWin = widget.outcome is OutcomeWin;
    if (isWin && !wasWin) {
      widget.reduceMotion ? _winLine.value = 1 : _winLine.forward(from: 0);
    } else if (!isWin) {
      _winLine.value = 0;
    }
  }

  @override
  void dispose() {
    _ring.dispose();
    _winLine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final extent = math.min(constraints.maxWidth, constraints.maxHeight);
        final geo = BoardGeometry(extent, cells: widget.board.size);
        final game = context.gameColors;
        final winning = widget.outcome.winningCells;
        final finished = widget.outcome.isOver;

        final marbles = <Widget>[];
        final ids = <int>{};
        for (final (pos, marble) in widget.board.marbles) {
          final isNew = !_firstBuild && !_previousIds.contains(marble.id);
          ids.add(marble.id);
          final topLeft = geo.topLeftOf(pos);
          marbles.add(
            AnimatedPositioned(
              key: ValueKey<(String, int)>(('marble', marble.id)),
              left: topLeft.dx,
              top: topLeft.dy,
              width: geo.cellSize,
              height: geo.cellSize,
              duration: widget.reduceMotion
                  ? Duration.zero
                  : widget.rotateDuration,
              curve: Curves.easeInOutCubic,
              child: Center(
                child: MarbleView(
                  palette: widget.skin.paletteFor(marble.owner),
                  size: geo.marbleSize,
                  animateEntry: isNew,
                  dropDuration: widget.dropDuration,
                  highlight: winning.contains(pos),
                  glowColor: game.winGlow,
                  dimmed: finished && !winning.contains(pos),
                  lastMove: !finished && marble.id == widget.lastMarbleId,
                  shakeTrigger: widget.invalidTap == pos
                      ? widget.invalidTapCount
                      : 0,
                  reduceMotion: widget.reduceMotion,
                ),
              ),
            ),
          );
        }
        _firstBuild = false;
        _previousIds = ids;

        return Center(
          child: SizedBox.square(
            dimension: extent,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(extent * 0.07),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: extent * 0.08,
                    offset: Offset(0, extent * 0.03),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Positioned.fill(
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: BoardPainter(
                          colors: game,
                          cells: widget.board.size,
                          rotation: _ring,
                        ),
                      ),
                    ),
                  ),
                  if (widget.invalidTap != null && widget.invalidTapCount > 0)
                    _InvalidFlash(
                      key: ValueKey<(String, int)>((
                        'flash',
                        widget.invalidTapCount,
                      )),
                      rect: geo.cellRect(widget.invalidTap!),
                      color: game.danger,
                    ),
                  ...marbles,
                  if (widget.outcome case OutcomeWin(:final lines))
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(
                          painter: WinLinePainter(
                            lines: lines,
                            color: game.winGlow,
                            progress: CurvedAnimation(
                              parent: _winLine,
                              curve: Curves.easeOutCubic,
                            ),
                            cells: widget.board.size,
                          ),
                        ),
                      ),
                    ),
                  for (final pos in widget.board.positions)
                    Positioned.fromRect(
                      rect: geo.cellRect(pos),
                      child: _CellTarget(
                        position: pos,
                        owner: widget.board.at(pos)?.owner,
                        geo: geo,
                        enabled: widget.interactive,
                        ghost: widget.currentPlayer == null
                            ? null
                            : widget.skin.paletteFor(widget.currentPlayer!),
                        onTap: widget.onCellTap,
                        playerName: widget.playerName,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Transparent tap target per cell with hover preview and semantics.
class _CellTarget extends StatefulWidget {
  const _CellTarget({
    required this.position,
    required this.owner,
    required this.geo,
    required this.enabled,
    required this.ghost,
    required this.onTap,
    required this.playerName,
  });

  final Position position;
  final Player? owner;
  final BoardGeometry geo;
  final bool enabled;
  final MarblePalette? ghost;
  final ValueChanged<Position>? onTap;
  final String Function(Player player)? playerName;

  @override
  State<_CellTarget> createState() => _CellTargetState();
}

class _CellTargetState extends State<_CellTarget> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = widget.position;
    final owner = widget.owner;
    final empty = owner == null;
    final label = empty
        ? l10n.cellEmpty(p.row + 1, p.col + 1)
        : l10n.cellOwned(
            p.row + 1,
            p.col + 1,
            widget.playerName?.call(owner) ?? '',
          );
    final canTap = widget.enabled && widget.onTap != null;
    final showGhost = _hover && empty && canTap && widget.ghost != null;

    return Semantics(
      label: label,
      button: canTap && empty,
      enabled: canTap,
      onTapHint: canTap && empty ? l10n.cellHint : null,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: canTap && empty
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Material(
          type: MaterialType.transparency,
          child: InkResponse(
            onTap: canTap ? () => widget.onTap!(p) : null,
            radius: widget.geo.wellRadius,
            splashColor: widget.ghost?.base.withValues(alpha: 0.25),
            highlightColor: Colors.transparent,
            child: Center(
              child: AnimatedOpacity(
                opacity: showGhost ? 0.38 : 0,
                duration: const Duration(milliseconds: 140),
                child: widget.ghost == null
                    ? const SizedBox.shrink()
                    : MarbleDot(
                        palette: widget.ghost!,
                        size: widget.geo.marbleSize,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Red ring that flashes on a rejected cell.
class _InvalidFlash extends StatelessWidget {
  const _InvalidFlash({required this.rect, required this.color, super.key});

  final Rect rect;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned.fromRect(
      rect: rect,
      child: IgnorePointer(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 1, end: 0),
          duration: const Duration(milliseconds: 520),
          builder: (context, v, _) => Center(
            child: Container(
              width: rect.width * (0.84 + 0.12 * (1 - v)),
              height: rect.height * (0.84 + 0.12 * (1 - v)),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color.withValues(alpha: v), width: 3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
