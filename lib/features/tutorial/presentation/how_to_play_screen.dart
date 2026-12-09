import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/marble_skins.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../game/domain/board.dart';
import '../../game/domain/game_engine.dart';
import '../../game/domain/game_outcome.dart';
import '../../game/domain/game_snapshot.dart';
import '../../game/domain/marble.dart';
import '../../game/domain/player.dart';
import '../../game/domain/position.dart';
import '../../game/presentation/widgets/board_canvas.dart';
import '../../game/presentation/widgets/player_card.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/domain/app_settings.dart';

class HowToPlayScreen extends ConsumerStatefulWidget {
  const HowToPlayScreen({super.key});

  @override
  ConsumerState<HowToPlayScreen> createState() => _HowToPlayScreenState();
}

class _HowToPlayScreenState extends ConsumerState<HowToPlayScreen> {
  final _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int delta) {
    final reduce = ref.read(settingsControllerProvider).reduceMotion;
    final target = _index + delta;
    if (reduce) {
      _pages.jumpToPage(target);
    } else {
      unawaited(
        _pages.animateToPage(
          target,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );
    final reduce = ref.reduceMotion(context);

    final pages = <(String, String, Widget)>[
      (
        l10n.tutorial1Title,
        l10n.tutorial1Body,
        _DemoBoard(frames: _placeFrames(), skin: skin, reduceMotion: reduce),
      ),
      (
        l10n.tutorial2Title,
        l10n.tutorial2Body,
        _DemoBoard(frames: _rotateFrames(), skin: skin, reduceMotion: reduce),
      ),
      (
        l10n.tutorial3Title,
        l10n.tutorial3Body,
        _DemoBoard(
          frames: _outcomeFrames(const <String>[
            '.1..',
            '1...',
            '1...',
            '.2.2',
          ], const Position(0, 0)),
          skin: skin,
          reduceMotion: reduce,
        ),
      ),
      (
        l10n.tutorial4Title,
        l10n.tutorial4Body,
        _DemoBoard(
          frames: _outcomeFrames(const <String>[
            '22..',
            '2..1',
            '2..1',
            '..1.',
          ], const Position(3, 3)),
          skin: skin,
          reduceMotion: reduce,
        ),
      ),
      (l10n.tutorial5Title, l10n.tutorial5Body, _TimerDemo(skin: skin)),
    ];
    final last = _index == pages.length - 1;

    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.tutorialTitle)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: PageView.builder(
                      controller: _pages,
                      itemCount: pages.length,
                      onPageChanged: (i) => setState(() => _index = i),
                      itemBuilder: (context, i) {
                        final (title, body, demo) = pages[i];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: <Widget>[
                              const SizedBox(height: 8),
                              Expanded(
                                child: Center(
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 340,
                                      maxHeight: 340,
                                    ),
                                    child: demo,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                title,
                                style: context.text.headlineSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                body,
                                style: context.text.bodyLarge?.copyWith(
                                  color: context.colors.onSurfaceVariant,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  _Dots(count: pages.length, index: _index),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                    child: Row(
                      children: <Widget>[
                        AnimatedOpacity(
                          opacity: _index == 0 ? 0 : 1,
                          duration: const Duration(milliseconds: 200),
                          child: TextButton(
                            onPressed: _index == 0 ? null : () => _go(-1),
                            child: Text(l10n.back),
                          ),
                        ),
                        const Spacer(),
                        FilledButton(
                          onPressed: last
                              ? () => context.go(Routes.home)
                              : () => _go(1),
                          child: Text(last ? l10n.letsPlay : l10n.next),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static List<_Frame> _placeFrames() {
    final empty = Board.empty();
    final one = empty.place(
      const Position(1, 2),
      const Marble(id: 1, owner: Player.one),
    );
    final two = one.place(
      const Position(2, 0),
      const Marble(id: 2, owner: Player.two),
    );
    return <_Frame>[
      _Frame(empty, const Duration(milliseconds: 900)),
      _Frame(one, const Duration(milliseconds: 1300), lastMarbleId: 1),
      _Frame(two, const Duration(milliseconds: 1600), lastMarbleId: 2),
    ];
  }

  static List<_Frame> _rotateFrames() {
    var board = Board.fromAscii(const <String>['1.2.', '.12.', '2..1', '..2.']);
    final frames = <_Frame>[_Frame(board, const Duration(milliseconds: 900))];
    for (var i = 0; i < 4; i++) {
      board = board.rotated();
      frames.add(
        _Frame(board, const Duration(milliseconds: 1100), rotating: true),
      );
    }
    return frames;
  }

  static List<_Frame> _outcomeFrames(List<String> rows, Position move) {
    final snap = GameSnapshot(board: Board.fromAscii(rows), nextMarbleId: 50);
    final r = GameEngine.applyMove(snap, move);
    return <_Frame>[
      _Frame(snap.board, const Duration(milliseconds: 1000)),
      _Frame(r.afterPlace, const Duration(milliseconds: 600), lastMarbleId: 50),
      _Frame(
        r.afterRotate,
        const Duration(milliseconds: 700),
        rotating: true,
        lastMarbleId: 50,
      ),
      _Frame(
        r.afterRotate,
        const Duration(milliseconds: 2400),
        outcome: r.outcome,
      ),
    ];
  }
}

class _Frame {
  const _Frame(
    this.board,
    this.hold, {
    this.rotating = false,
    this.lastMarbleId,
    this.outcome = const GameOutcome.ongoing(),
  });

  final Board board;
  final Duration hold;
  final bool rotating;
  final int? lastMarbleId;
  final GameOutcome outcome;
}

/// Loops through scripted board frames using the real [BoardCanvas].
class _DemoBoard extends StatefulWidget {
  const _DemoBoard({
    required this.frames,
    required this.skin,
    required this.reduceMotion,
  });

  final List<_Frame> frames;
  final MarbleSkin skin;
  final bool reduceMotion;

  @override
  State<_DemoBoard> createState() => _DemoBoardState();
}

class _DemoBoardState extends State<_DemoBoard> {
  int _i = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  void _schedule() {
    _timer = Timer(widget.frames[_i].hold, () {
      if (!mounted) return;
      setState(() => _i = (_i + 1) % widget.frames.length);
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.frames[_i];
    return AspectRatio(
      aspectRatio: 1,
      child: ExcludeSemantics(
        child: BoardCanvas(
          board: f.board,
          skin: widget.skin,
          rotating: f.rotating,
          lastMarbleId: f.lastMarbleId,
          outcome: f.outcome,
          reduceMotion: widget.reduceMotion,
        ),
      ),
    );
  }
}

class _TimerDemo extends StatefulWidget {
  const _TimerDemo({required this.skin});

  final MarbleSkin skin;

  @override
  State<_TimerDemo> createState() => _TimerDemoState();
}

class _TimerDemoState extends State<_TimerDemo> {
  static const _turn = Duration(seconds: 5);
  late DateTime _deadline;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _deadline = clock.now().add(_turn);
    _timer = Timer.periodic(
      _turn + const Duration(milliseconds: 600),
      (_) => setState(() => _deadline = clock.now().add(_turn)),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Center(
        child: Transform.scale(
          scale: 1.4,
          child: PlayerCard(
            name: context.l10n.playerNumber(1),
            palette: widget.skin.paletteFor(Player.one),
            active: true,
            marbleCount: 3,
            turnLength: _turn,
            deadline: _deadline,
          ),
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == index ? 22 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index
                  ? context.colors.primary
                  : context.colors.onSurface.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
