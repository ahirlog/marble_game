import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Marble Game'**
  String get appTitle;

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'Place. Rotate. Align four.'**
  String get homeTagline;

  /// No description provided for @homeContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get homeContinue;

  /// No description provided for @homeContinueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Resume your unfinished game'**
  String get homeContinueSubtitle;

  /// No description provided for @homePlayFriend.
  ///
  /// In en, this message translates to:
  /// **'Play vs Friend'**
  String get homePlayFriend;

  /// No description provided for @homePlayFriendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Two players, one device'**
  String get homePlayFriendSubtitle;

  /// No description provided for @homePlayCpu.
  ///
  /// In en, this message translates to:
  /// **'Play vs CPU'**
  String get homePlayCpu;

  /// No description provided for @homePlayCpuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge the computer'**
  String get homePlayCpuSubtitle;

  /// No description provided for @homeHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get homeHowToPlay;

  /// No description provided for @homeStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get homeStats;

  /// No description provided for @homeSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeSettings;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @difficultyEasyHint.
  ///
  /// In en, this message translates to:
  /// **'Plays at random'**
  String get difficultyEasyHint;

  /// No description provided for @difficultyMediumHint.
  ///
  /// In en, this message translates to:
  /// **'Thinks a move ahead'**
  String get difficultyMediumHint;

  /// No description provided for @difficultyHardHint.
  ///
  /// In en, this message translates to:
  /// **'Searches deep. Good luck.'**
  String get difficultyHardHint;

  /// No description provided for @cpuSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Play vs CPU'**
  String get cpuSheetTitle;

  /// No description provided for @cpuSheetDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get cpuSheetDifficulty;

  /// No description provided for @cpuSheetOrder.
  ///
  /// In en, this message translates to:
  /// **'Who goes first?'**
  String get cpuSheetOrder;

  /// No description provided for @cpuSheetYouFirst.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get cpuSheetYouFirst;

  /// No description provided for @cpuSheetCpuFirst.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get cpuSheetCpuFirst;

  /// No description provided for @startGame.
  ///
  /// In en, this message translates to:
  /// **'Start game'**
  String get startGame;

  /// No description provided for @playerNumber.
  ///
  /// In en, this message translates to:
  /// **'Player {number}'**
  String playerNumber(int number);

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @cpu.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get cpu;

  /// No description provided for @turnOf.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s turn'**
  String turnOf(String name);

  /// No description provided for @yourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn'**
  String get yourTurn;

  /// No description provided for @cpuThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get cpuThinking;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @quitToHome.
  ///
  /// In en, this message translates to:
  /// **'Quit to home'**
  String get quitToHome;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @moves.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get moves;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @winsTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} wins!'**
  String winsTitle(String name);

  /// No description provided for @youWin.
  ///
  /// In en, this message translates to:
  /// **'You win!'**
  String get youWin;

  /// No description provided for @cpuWins.
  ///
  /// In en, this message translates to:
  /// **'CPU wins'**
  String get cpuWins;

  /// No description provided for @drawTitle.
  ///
  /// In en, this message translates to:
  /// **'It\'s a draw'**
  String get drawTitle;

  /// No description provided for @drawBoardFull.
  ///
  /// In en, this message translates to:
  /// **'The board is full and nobody lined up four.'**
  String get drawBoardFull;

  /// No description provided for @drawBothAligned.
  ///
  /// In en, this message translates to:
  /// **'The rotation lined up both players at once.'**
  String get drawBothAligned;

  /// No description provided for @winSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Four in a line after {turns, plural, =1{1 turn} other{{turns} turns}}.'**
  String winSubtitle(int turns);

  /// No description provided for @rematch.
  ///
  /// In en, this message translates to:
  /// **'Rematch'**
  String get rematch;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No moves yet'**
  String get historyEmpty;

  /// No description provided for @historyPlaced.
  ///
  /// In en, this message translates to:
  /// **'Placed on {cell}'**
  String historyPlaced(String cell);

  /// No description provided for @historyAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto move (time ran out)'**
  String get historyAuto;

  /// No description provided for @historySkipped.
  ///
  /// In en, this message translates to:
  /// **'Ran out of time'**
  String get historySkipped;

  /// No description provided for @turnLabel.
  ///
  /// In en, this message translates to:
  /// **'Turn {turn}'**
  String turnLabel(int turn);

  /// No description provided for @leaveGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave game?'**
  String get leaveGameTitle;

  /// No description provided for @leaveGameBody.
  ///
  /// In en, this message translates to:
  /// **'Your game is saved. You can continue it later from the home screen.'**
  String get leaveGameBody;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @cellEmpty.
  ///
  /// In en, this message translates to:
  /// **'Row {row}, column {col}, empty'**
  String cellEmpty(int row, int col);

  /// No description provided for @cellOwned.
  ///
  /// In en, this message translates to:
  /// **'Row {row}, column {col}, {name}\'s marble'**
  String cellOwned(int row, int col, String name);

  /// No description provided for @cellHint.
  ///
  /// In en, this message translates to:
  /// **'Place marble'**
  String get cellHint;

  /// No description provided for @secondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds left'**
  String secondsLeft(int seconds);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsMarbles.
  ///
  /// In en, this message translates to:
  /// **'Marble colors'**
  String get settingsMarbles;

  /// No description provided for @skinOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get skinOcean;

  /// No description provided for @skinClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get skinClassic;

  /// No description provided for @skinNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon'**
  String get skinNeon;

  /// No description provided for @settingsGameplay.
  ///
  /// In en, this message translates to:
  /// **'Gameplay'**
  String get settingsGameplay;

  /// No description provided for @settingsTurnTimer.
  ///
  /// In en, this message translates to:
  /// **'Turn timer'**
  String get settingsTurnTimer;

  /// No description provided for @timerOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get timerOff;

  /// No description provided for @timerSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String timerSeconds(int seconds);

  /// No description provided for @settingsTimeout.
  ///
  /// In en, this message translates to:
  /// **'When time runs out'**
  String get settingsTimeout;

  /// No description provided for @timeoutSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip turn'**
  String get timeoutSkip;

  /// No description provided for @timeoutRandom.
  ///
  /// In en, this message translates to:
  /// **'Random move'**
  String get timeoutRandom;

  /// No description provided for @settingsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get settingsFeedback;

  /// No description provided for @settingsSound.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get settingsSound;

  /// No description provided for @settingsHaptics.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get settingsHaptics;

  /// No description provided for @settingsReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReduceMotion;

  /// No description provided for @settingsReduceMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Shorter, simpler animations'**
  String get settingsReduceMotionHint;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsData;

  /// No description provided for @settingsResetStats.
  ///
  /// In en, this message translates to:
  /// **'Reset statistics'**
  String get settingsResetStats;

  /// No description provided for @resetStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset statistics?'**
  String get resetStatsTitle;

  /// No description provided for @resetStatsBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes every recorded game.'**
  String get resetStatsBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @statsResetDone.
  ///
  /// In en, this message translates to:
  /// **'Statistics reset'**
  String get statsResetDone;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(String version);

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get settingsLicenses;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsVsFriend.
  ///
  /// In en, this message translates to:
  /// **'vs Friend'**
  String get statsVsFriend;

  /// No description provided for @statsVsCpu.
  ///
  /// In en, this message translates to:
  /// **'vs CPU'**
  String get statsVsCpu;

  /// No description provided for @statsGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get statsGames;

  /// No description provided for @statsWins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get statsWins;

  /// No description provided for @statsLosses.
  ///
  /// In en, this message translates to:
  /// **'Losses'**
  String get statsLosses;

  /// No description provided for @statsDraws.
  ///
  /// In en, this message translates to:
  /// **'Draws'**
  String get statsDraws;

  /// No description provided for @statsWinRate.
  ///
  /// In en, this message translates to:
  /// **'Win rate'**
  String get statsWinRate;

  /// No description provided for @statsStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get statsStreak;

  /// No description provided for @statsBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get statsBestStreak;

  /// No description provided for @statsFastestWin.
  ///
  /// In en, this message translates to:
  /// **'Fastest win'**
  String get statsFastestWin;

  /// No description provided for @statsTurns.
  ///
  /// In en, this message translates to:
  /// **'{turns, plural, =1{1 turn} other{{turns} turns}}'**
  String statsTurns(int turns);

  /// No description provided for @statsNoGames.
  ///
  /// In en, this message translates to:
  /// **'No games yet. Go play!'**
  String get statsNoGames;

  /// No description provided for @statsTotal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No games played} =1{1 game played} other{{count} games played}}'**
  String statsTotal(int count);

  /// No description provided for @tutorialTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get tutorialTitle;

  /// No description provided for @tutorial1Title.
  ///
  /// In en, this message translates to:
  /// **'Place a marble'**
  String get tutorial1Title;

  /// No description provided for @tutorial1Body.
  ///
  /// In en, this message translates to:
  /// **'On your turn, tap any empty cell to drop one of your marbles.'**
  String get tutorial1Body;

  /// No description provided for @tutorial2Title.
  ///
  /// In en, this message translates to:
  /// **'Everything rotates'**
  String get tutorial2Title;

  /// No description provided for @tutorial2Body.
  ///
  /// In en, this message translates to:
  /// **'After every move, the outer ring and the inner ring both shift one step counterclockwise.'**
  String get tutorial2Body;

  /// No description provided for @tutorial3Title.
  ///
  /// In en, this message translates to:
  /// **'Line up four'**
  String get tutorial3Title;

  /// No description provided for @tutorial3Body.
  ///
  /// In en, this message translates to:
  /// **'Own a full row, column or diagonal after the rotation to win. Careful: the spin can finish your opponent\'s line too!'**
  String get tutorial3Body;

  /// No description provided for @tutorial4Title.
  ///
  /// In en, this message translates to:
  /// **'Draws'**
  String get tutorial4Title;

  /// No description provided for @tutorial4Body.
  ///
  /// In en, this message translates to:
  /// **'If both players line up at the same time, or the board fills up, the game is a draw.'**
  String get tutorial4Body;

  /// No description provided for @tutorial5Title.
  ///
  /// In en, this message translates to:
  /// **'Beat the clock'**
  String get tutorial5Title;

  /// No description provided for @tutorial5Body.
  ///
  /// In en, this message translates to:
  /// **'Every turn is timed. Run out and you lose the turn, or a random move is played for you. Change it in Settings.'**
  String get tutorial5Body;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @letsPlay.
  ///
  /// In en, this message translates to:
  /// **'Let\'s play'**
  String get letsPlay;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
