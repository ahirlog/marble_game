import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/marble_skins.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../settings/application/settings_controller.dart';
import '../application/game_controller.dart';
import '../application/game_state.dart';
import '../application/game_timings.dart';
import '../data/saved_game_repository.dart';
import '../domain/game_config.dart';
import '../domain/game_outcome.dart';
import '../domain/player.dart';
import 'player_labels.dart';
import 'widgets/board_canvas.dart';
import 'widgets/confetti_burst.dart';
import 'widgets/move_history_sheet.dart';
import 'widgets/pause_overlay.dart';
import 'widgets/player_card.dart';
import 'widgets/result_sheet.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({required this.args, super.key});

  final GameRouteArgs args;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  /// Fixed for the lifetime of the screen; it is the provider family key.
  late final GameLaunch _launch;
  late final AppLifecycleListener _lifecycle;
  int _confettiRun = 0;
  bool _showConfetti = false;

  NotifierProvider<GameController, GameState> get _provider =>
      gameControllerProvider(_launch);

  GameController get _controller => ref.read(_provider.notifier);

  @override
  void initState() {
    super.initState();
    final args = widget.args;
    final settings = ref.read(settingsControllerProvider);
    _launch = args.resume && ref.read(savedGameControllerProvider)
        ? GameLaunch.resume
        : GameLaunch(
            config: settings.configFor(
              args.mode,
              difficulty: args.difficulty,
              playFirst: args.playFirst,
            ),
          );
    _lifecycle = AppLifecycleListener(
      onHide: _autoPause,
      onInactive: _autoPause,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _autoPause() {
    if (!ref.read(_provider).isFinished) _controller.pause();
  }

  Future<void> _onFinished(GameState s) async {
    final reduce =
        ref.read(settingsControllerProvider).reduceMotion ||
        MediaQuery.disableAnimationsOf(context);
    final humanWon = switch (s.outcome) {
      OutcomeWin(:final winner) => !s.config.isCpu(winner),
      _ => false,
    };
    if (humanWon && !reduce) {
      setState(() {
        _showConfetti = true;
        _confettiRun++;
      });
    }
    await Future<void>.delayed(ref.read(gameTimingsProvider).resultDelay);
    if (!mounted || !ref.read(_provider).isFinished) return;
    final action = await ResultSheet.show(
      context,
      outcome: s.outcome,
      config: s.config,
      skin: ref.read(settingsControllerProvider).marbleSkin,
      turns: s.turn - 1,
      reduceMotion: reduce,
    );
    if (!mounted) return;
    switch (action) {
      case ResultAction.rematch:
        _rematch();
      case ResultAction.home:
        context.go(Routes.home);
      case null:
        break;
    }
  }

  void _rematch() {
    setState(() => _showConfetti = false);
    _controller.restart();
  }

  Future<void> _confirmLeave() async {
    _controller.pause();
    final l10n = context.l10n;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.leaveGameTitle),
        content: Text(l10n.leaveGameBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.stay),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.leave),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (leave ?? false) {
      context.go(Routes.home);
    } else {
      _controller.resume();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(_provider.select((s) => s.phase), (previous, next) {
      if (next == GamePhase.finished && previous != GamePhase.finished) {
        unawaited(_onFinished(ref.read(_provider)));
      }
    });

    final isPaused = ref.watch(_provider.select((s) => s.isPaused));
    final canLeaveFreely = ref.watch(
      _provider.select((s) => s.isFinished || s.history.isEmpty),
    );
    final winner = ref.watch(
      _provider.select(
        (s) =>
            s.outcome is OutcomeWin ? (s.outcome as OutcomeWin).winner : null,
      ),
    );
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );

    return PopScope(
      canPop: canLeaveFreely,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmLeave());
      },
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.keyZ, control: true):
              _controller.undo,
          const SingleActivator(LogicalKeyboardKey.keyZ, meta: true):
              _controller.undo,
          const SingleActivator(LogicalKeyboardKey.keyP): () =>
              isPaused ? _controller.resume() : _controller.pause(),
          const SingleActivator(LogicalKeyboardKey.escape): () =>
              isPaused ? _controller.resume() : _controller.pause(),
        },
        child: Focus(
          autofocus: true,
          child: GradientBackground(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Stack(
                children: <Widget>[
                  SafeArea(
                    child: LayoutBuilder(
                      builder: (context, box) {
                        final wide =
                            box.maxWidth >= 640 &&
                            box.maxWidth > box.maxHeight * 1.15;
                        return wide ? _wideLayout() : _tallLayout();
                      },
                    ),
                  ),
                  if (_showConfetti && winner != null)
                    Positioned.fill(
                      child: ConfettiBurst(
                        key: ValueKey<int>(_confettiRun),
                        colors: <Color>[
                          skin.paletteFor(winner).base,
                          skin.paletteFor(winner).light,
                          context.gameColors.winGlow,
                          Colors.white,
                        ],
                      ),
                    ),
                  Positioned.fill(
                    child: IgnorePointer(
                      ignoring: !isPaused,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: isPaused
                            ? PauseOverlay(
                                onResume: _controller.resume,
                                onRestart: () {
                                  _controller
                                    ..restart()
                                    ..resume();
                                },
                                onQuit: () => context.go(Routes.home),
                              )
                            : const SizedBox.expand(),
                      ),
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

  Widget _tallLayout() => Column(
    children: <Widget>[
      _TopBar(launch: _launch, onBack: () => Navigator.of(context).maybePop()),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: _PlayersRow(launch: _launch),
      ),
      const SizedBox(height: 12),
      _StatusText(launch: _launch),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560, maxHeight: 560),
              child: _GameBoard(launch: _launch),
            ),
          ),
        ),
      ),
      _ControlBar(launch: _launch, onRematch: _rematch),
      const SizedBox(height: 12),
    ],
  );

  Widget _wideLayout() => Row(
    children: <Widget>[
      Expanded(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(child: _GameBoard(launch: _launch)),
        ),
      ),
      SizedBox(
        width: 340,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 8, 16, 16),
          child: Column(
            children: <Widget>[
              _TopBar(
                launch: _launch,
                onBack: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(height: 16),
              _PlayersRow(launch: _launch, vertical: true),
              const Spacer(),
              _StatusText(launch: _launch),
              const SizedBox(height: 16),
              _ControlBar(launch: _launch, onRematch: _rematch),
            ],
          ),
        ),
      ),
    ],
  );
}

class _TopBar extends ConsumerWidget {
  const _TopBar({required this.launch, required this.onBack});

  final GameLaunch launch;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gameControllerProvider(launch);
    final (config, turn, finished) = ref.watch(
      provider.select((s) => (s.config, s.turn, s.isFinished)),
    );
    final l10n = context.l10n;
    final mode = config.isVsCpu
        ? '${l10n.statsVsCpu} · ${context.difficultyName(config.difficulty)}'
        : l10n.statsVsFriend;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
      child: Row(
        children: <Widget>[
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          Expanded(
            child: Column(
              children: <Widget>[
                Text(mode, style: context.text.titleMedium),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Text(
                    l10n.turnLabel(turn),
                    key: ValueKey<int>(turn),
                    style: context.text.labelMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.pause,
            onPressed: finished ? null : ref.read(provider.notifier).pause,
            icon: const Icon(Icons.pause_rounded),
          ),
        ],
      ),
    );
  }
}

class _PlayersRow extends ConsumerWidget {
  const _PlayersRow({required this.launch, this.vertical = false});

  final GameLaunch launch;
  final bool vertical;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(gameControllerProvider(launch));
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );
    final winner = switch (s.outcome) {
      OutcomeWin(:final winner) => winner,
      _ => null,
    };

    Widget card(Player p) {
      final active = !s.isFinished && s.currentPlayer == p;
      final isCpu = s.config.isCpu(p);
      return PlayerCard(
        name: context.playerName(s.config, p),
        palette: skin.paletteFor(p),
        active: active,
        winner: winner == p,
        marbleCount: s.board.countOf(p),
        thinking: active && s.phase == GamePhase.cpuThinking,
        turnLength: isCpu ? null : s.turnLength,
        deadline: active ? s.turnDeadline : null,
        pausedRemaining: active ? s.pausedRemaining : null,
        alignEnd: !vertical && p == Player.two,
      );
    }

    if (vertical) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          card(Player.one),
          const SizedBox(height: 12),
          card(Player.two),
        ],
      );
    }
    return Row(
      children: <Widget>[
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: card(Player.one),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: card(Player.two),
          ),
        ),
      ],
    );
  }
}

class _StatusText extends ConsumerWidget {
  const _StatusText({required this.launch});

  final GameLaunch launch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(gameControllerProvider(launch));
    final l10n = context.l10n;
    final text = switch (s) {
      GameState(isFinished: true, outcome: OutcomeWin(:final winner)) =>
        s.config.isVsCpu
            ? (s.config.isCpu(winner) ? l10n.cpuWins : l10n.youWin)
            : l10n.winsTitle(context.playerName(s.config, winner)),
      GameState(isFinished: true) => l10n.drawTitle,
      GameState(isPaused: true) => l10n.paused,
      GameState(phase: GamePhase.cpuThinking) => l10n.cpuThinking,
      GameState(config: GameConfig(isVsCpu: true)) => l10n.yourTurn,
      _ => l10n.turnOf(context.playerName(s.config, s.currentPlayer)),
    };
    return Semantics(
      liveRegion: true,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.3),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: Text(
          text,
          key: ValueKey<String>(text),
          style: context.text.headlineSmall,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _GameBoard extends ConsumerWidget {
  const _GameBoard({required this.launch});

  final GameLaunch launch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gameControllerProvider(launch);
    final s = ref.watch(
      provider.select(
        (s) => (
          board: s.board,
          phase: s.phase,
          lastMarbleId: s.lastMarbleId,
          outcome: s.outcome,
          canInteract: s.canInteract,
          currentPlayer: s.currentPlayer,
          invalidTap: s.invalidTap,
          invalidTapCount: s.invalidTapCount,
          config: s.config,
        ),
      ),
    );
    final skin = ref.watch(
      settingsControllerProvider.select((s) => s.marbleSkin),
    );
    final timings = ref.watch(gameTimingsProvider);

    return AspectRatio(
      aspectRatio: 1,
      child: BoardCanvas(
        board: s.board,
        skin: skin,
        rotating: s.phase == GamePhase.rotating,
        rotateDuration: timings.rotate,
        dropDuration: timings.place,
        lastMarbleId: s.lastMarbleId,
        outcome: s.outcome,
        interactive: s.canInteract,
        currentPlayer: s.canInteract ? s.currentPlayer : null,
        onCellTap: ref.read(provider.notifier).play,
        invalidTap: s.invalidTap,
        invalidTapCount: s.invalidTapCount,
        playerName: (p) => context.playerName(s.config, p),
        reduceMotion: ref.reduceMotion(context),
      ),
    );
  }
}

class _ControlBar extends ConsumerWidget {
  const _ControlBar({required this.launch, required this.onRematch});

  final GameLaunch launch;
  final VoidCallback onRematch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gameControllerProvider(launch);
    final (canUndo, finished, moves) = ref.watch(
      provider.select((s) => (s.canUndo, s.isFinished, s.history.length)),
    );
    final controller = ref.read(provider.notifier);
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, box) {
          // Icon-only buttons on narrow phones; labels when there is room.
          final compact = box.maxWidth < 420;
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              _ControlButton(
                icon: Icons.undo_rounded,
                label: l10n.undo,
                compact: compact,
                onPressed: canUndo ? controller.undo : null,
              ),
              const SizedBox(width: 8),
              _ControlButton(
                icon: Icons.format_list_numbered_rounded,
                label: l10n.moves,
                compact: compact,
                badge: moves,
                onPressed: () => MoveHistorySheet.show(context, launch),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, a) =>
                      ScaleTransition(scale: a, child: child),
                  child: finished
                      ? FilledButton.icon(
                          key: const ValueKey<String>('rematch'),
                          onPressed: onRematch,
                          icon: const Icon(Icons.replay_rounded),
                          label: Text(
                            l10n.rematch,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        )
                      : _ControlButton(
                          key: const ValueKey<String>('restart'),
                          icon: Icons.restart_alt_rounded,
                          label: l10n.restart,
                          compact: compact,
                          onPressed: moves == 0 ? null : controller.restart,
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.compact = false,
    this.badge,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool compact;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    final Widget button = compact
        ? IconButton.filledTonal(
            tooltip: label,
            onPressed: onPressed,
            icon: Icon(icon),
            style: IconButton.styleFrom(minimumSize: const Size(52, 52)),
          )
        : Tooltip(
            message: label,
            child: FilledButton.tonalIcon(
              onPressed: onPressed,
              icon: Icon(icon),
              label: Text(label),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          );
    if (badge == null || badge == 0) return button;
    return Badge.count(count: badge!, child: button);
  }
}
