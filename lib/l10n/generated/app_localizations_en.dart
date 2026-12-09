// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Marble Game';

  @override
  String get homeTagline => 'Place. Rotate. Align four.';

  @override
  String get homeContinue => 'Continue';

  @override
  String get homeContinueSubtitle => 'Resume your unfinished game';

  @override
  String get homePlayFriend => 'Play vs Friend';

  @override
  String get homePlayFriendSubtitle => 'Two players, one device';

  @override
  String get homePlayCpu => 'Play vs CPU';

  @override
  String get homePlayCpuSubtitle => 'Challenge the computer';

  @override
  String get homeHowToPlay => 'How to play';

  @override
  String get homeStats => 'Stats';

  @override
  String get homeSettings => 'Settings';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get difficultyEasyHint => 'Plays at random';

  @override
  String get difficultyMediumHint => 'Thinks a move ahead';

  @override
  String get difficultyHardHint => 'Searches deep. Good luck.';

  @override
  String get cpuSheetTitle => 'Play vs CPU';

  @override
  String get cpuSheetDifficulty => 'Difficulty';

  @override
  String get cpuSheetOrder => 'Who goes first?';

  @override
  String get cpuSheetYouFirst => 'You';

  @override
  String get cpuSheetCpuFirst => 'CPU';

  @override
  String get startGame => 'Start game';

  @override
  String playerNumber(int number) {
    return 'Player $number';
  }

  @override
  String get you => 'You';

  @override
  String get cpu => 'CPU';

  @override
  String turnOf(String name) {
    return '$name\'s turn';
  }

  @override
  String get yourTurn => 'Your turn';

  @override
  String get cpuThinking => 'Thinking…';

  @override
  String get paused => 'Paused';

  @override
  String get resume => 'Resume';

  @override
  String get restart => 'Restart';

  @override
  String get quitToHome => 'Quit to home';

  @override
  String get undo => 'Undo';

  @override
  String get moves => 'Moves';

  @override
  String get pause => 'Pause';

  @override
  String winsTitle(String name) {
    return '$name wins!';
  }

  @override
  String get youWin => 'You win!';

  @override
  String get cpuWins => 'CPU wins';

  @override
  String get drawTitle => 'It\'s a draw';

  @override
  String get drawBoardFull => 'The board is full and nobody lined up four.';

  @override
  String get drawBothAligned => 'The rotation lined up both players at once.';

  @override
  String winSubtitle(int turns) {
    String _temp0 = intl.Intl.pluralLogic(
      turns,
      locale: localeName,
      other: '$turns turns',
      one: '1 turn',
    );
    return 'Four in a line after $_temp0.';
  }

  @override
  String get rematch => 'Rematch';

  @override
  String get home => 'Home';

  @override
  String get historyEmpty => 'No moves yet';

  @override
  String historyPlaced(String cell) {
    return 'Placed on $cell';
  }

  @override
  String get historyAuto => 'Auto move (time ran out)';

  @override
  String get historySkipped => 'Ran out of time';

  @override
  String turnLabel(int turn) {
    return 'Turn $turn';
  }

  @override
  String get leaveGameTitle => 'Leave game?';

  @override
  String get leaveGameBody =>
      'Your game is saved. You can continue it later from the home screen.';

  @override
  String get leave => 'Leave';

  @override
  String get stay => 'Stay';

  @override
  String cellEmpty(int row, int col) {
    return 'Row $row, column $col, empty';
  }

  @override
  String cellOwned(int row, int col, String name) {
    return 'Row $row, column $col, $name\'s marble';
  }

  @override
  String get cellHint => 'Place marble';

  @override
  String secondsLeft(int seconds) {
    return '$seconds seconds left';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsMarbles => 'Marble colors';

  @override
  String get skinOcean => 'Ocean';

  @override
  String get skinClassic => 'Classic';

  @override
  String get skinNeon => 'Neon';

  @override
  String get settingsGameplay => 'Gameplay';

  @override
  String get settingsTurnTimer => 'Turn timer';

  @override
  String get timerOff => 'Off';

  @override
  String timerSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get settingsTimeout => 'When time runs out';

  @override
  String get timeoutSkip => 'Skip turn';

  @override
  String get timeoutRandom => 'Random move';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsSound => 'Sound effects';

  @override
  String get settingsHaptics => 'Vibration';

  @override
  String get settingsReduceMotion => 'Reduce motion';

  @override
  String get settingsReduceMotionHint => 'Shorter, simpler animations';

  @override
  String get settingsData => 'Data';

  @override
  String get settingsResetStats => 'Reset statistics';

  @override
  String get resetStatsTitle => 'Reset statistics?';

  @override
  String get resetStatsBody => 'This permanently deletes every recorded game.';

  @override
  String get cancel => 'Cancel';

  @override
  String get reset => 'Reset';

  @override
  String get statsResetDone => 'Statistics reset';

  @override
  String get settingsAbout => 'About';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get settingsLicenses => 'Open source licenses';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsVsFriend => 'vs Friend';

  @override
  String get statsVsCpu => 'vs CPU';

  @override
  String get statsGames => 'Games';

  @override
  String get statsWins => 'Wins';

  @override
  String get statsLosses => 'Losses';

  @override
  String get statsDraws => 'Draws';

  @override
  String get statsWinRate => 'Win rate';

  @override
  String get statsStreak => 'Streak';

  @override
  String get statsBestStreak => 'Best streak';

  @override
  String get statsFastestWin => 'Fastest win';

  @override
  String statsTurns(int turns) {
    String _temp0 = intl.Intl.pluralLogic(
      turns,
      locale: localeName,
      other: '$turns turns',
      one: '1 turn',
    );
    return '$_temp0';
  }

  @override
  String get statsNoGames => 'No games yet. Go play!';

  @override
  String statsTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count games played',
      one: '1 game played',
      zero: 'No games played',
    );
    return '$_temp0';
  }

  @override
  String get tutorialTitle => 'How to play';

  @override
  String get tutorial1Title => 'Place a marble';

  @override
  String get tutorial1Body =>
      'On your turn, tap any empty cell to drop one of your marbles.';

  @override
  String get tutorial2Title => 'Everything rotates';

  @override
  String get tutorial2Body =>
      'After every move, the outer ring and the inner ring both shift one step counterclockwise.';

  @override
  String get tutorial3Title => 'Line up four';

  @override
  String get tutorial3Body =>
      'Own a full row, column or diagonal after the rotation to win. Careful: the spin can finish your opponent\'s line too!';

  @override
  String get tutorial4Title => 'Draws';

  @override
  String get tutorial4Body =>
      'If both players line up at the same time, or the board fills up, the game is a draw.';

  @override
  String get tutorial5Title => 'Beat the clock';

  @override
  String get tutorial5Body =>
      'Every turn is timed. Run out and you lose the turn, or a random move is played for you. Change it in Settings.';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get letsPlay => 'Let\'s play';
}
