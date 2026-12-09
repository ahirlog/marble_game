// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameLaunch {

 GameConfig? get config;
/// Create a copy of GameLaunch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameLaunchCopyWith<GameLaunch> get copyWith => _$GameLaunchCopyWithImpl<GameLaunch>(this as GameLaunch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameLaunch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameLaunch&&(identical(other.config, _this.config) || other.config == _this.config));
}


@override
int get hashCode {
  final _this = this as GameLaunch;
  return Object.hash(runtimeType,_this.config);
}

@override
String toString() {
  final _this = this as GameLaunch;
  return 'GameLaunch(config: ${_this.config})';
}


}

/// @nodoc
abstract mixin class $GameLaunchCopyWith<$Res>  {
  factory $GameLaunchCopyWith(GameLaunch value, $Res Function(GameLaunch) _then) = _$GameLaunchCopyWithImpl;
@useResult
$Res call({
 GameConfig? config
});


$GameConfigCopyWith<$Res>? get config;

}
/// @nodoc
class _$GameLaunchCopyWithImpl<$Res>
    implements $GameLaunchCopyWith<$Res> {
  _$GameLaunchCopyWithImpl(this._self, this._then);

  final GameLaunch _self;
  final $Res Function(GameLaunch) _then;

/// Create a copy of GameLaunch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = freezed,}) {
  return _then(GameLaunch(
config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as GameConfig?,
  ));
}
/// Create a copy of GameLaunch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $GameConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameLaunch].
extension GameLaunchPatterns on GameLaunch {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameLaunch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameLaunch() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameLaunch value)  $default,){
final _that = this;
switch (_that) {
case _GameLaunch():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameLaunch value)?  $default,){
final _that = this;
switch (_that) {
case _GameLaunch() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameConfig? config)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameLaunch() when $default != null:
return $default(_that.config);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameConfig? config)  $default,) {final _that = this;
switch (_that) {
case _GameLaunch():
return $default(_that.config);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameConfig? config)?  $default,) {final _that = this;
switch (_that) {
case _GameLaunch() when $default != null:
return $default(_that.config);case _:
  return null;

}
}

}

/// @nodoc


class _GameLaunch implements GameLaunch {
  const _GameLaunch({this.config});
  

@override final  GameConfig? config;

/// Create a copy of GameLaunch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameLaunchCopyWith<_GameLaunch> get copyWith => __$GameLaunchCopyWithImpl<_GameLaunch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameLaunch&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode {
    return Object.hash(runtimeType,config);
}

@override
String toString() {
    return 'GameLaunch(config: $config)';
}


}

/// @nodoc
abstract mixin class _$GameLaunchCopyWith<$Res> implements $GameLaunchCopyWith<$Res> {
  factory _$GameLaunchCopyWith(_GameLaunch value, $Res Function(_GameLaunch) _then) = __$GameLaunchCopyWithImpl;
@override @useResult
$Res call({
 GameConfig? config
});


@override $GameConfigCopyWith<$Res>? get config;

}
/// @nodoc
class __$GameLaunchCopyWithImpl<$Res>
    implements _$GameLaunchCopyWith<$Res> {
  __$GameLaunchCopyWithImpl(this._self, this._then);

  final _GameLaunch _self;
  final $Res Function(_GameLaunch) _then;

/// Create a copy of GameLaunch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,}) {
  return _then(_GameLaunch(
config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as GameConfig?,
  ));
}

/// Create a copy of GameLaunch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $GameConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc
mixin _$GameState {

 GameConfig get config;/// Authoritative rules state for the turn being played.
 GameSnapshot get snapshot;/// Board shown on screen. Differs from `snapshot.board` while a move is
/// animating (after the drop, then after the rotation).
 Board get board; GamePhase get phase; GameOutcome get outcome;/// Id of the most recently placed marble, for highlighting.
 int? get lastMarbleId; List<HistoryEntry> get history;/// Snapshot before each history entry (same length as [history]).
 List<GameSnapshot> get undoStack;/// When the current human turn times out. `null` when no timer runs.
 DateTime? get turnDeadline;/// Time left on the turn while paused.
 Duration? get pausedRemaining; bool get isPaused;/// Last rejected tap; [invalidTapCount] changes on every rejection so the
/// UI can replay its shake animation.
 Position? get invalidTap; int get invalidTapCount;
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateCopyWith<GameState> get copyWith => _$GameStateCopyWithImpl<GameState>(this as GameState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.snapshot, _this.snapshot) || other.snapshot == _this.snapshot)&&(identical(other.board, _this.board) || other.board == _this.board)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.lastMarbleId, _this.lastMarbleId) || other.lastMarbleId == _this.lastMarbleId)&&const DeepCollectionEquality().equals(other.history, _this.history)&&const DeepCollectionEquality().equals(other.undoStack, _this.undoStack)&&(identical(other.turnDeadline, _this.turnDeadline) || other.turnDeadline == _this.turnDeadline)&&(identical(other.pausedRemaining, _this.pausedRemaining) || other.pausedRemaining == _this.pausedRemaining)&&(identical(other.isPaused, _this.isPaused) || other.isPaused == _this.isPaused)&&(identical(other.invalidTap, _this.invalidTap) || other.invalidTap == _this.invalidTap)&&(identical(other.invalidTapCount, _this.invalidTapCount) || other.invalidTapCount == _this.invalidTapCount));
}


@override
int get hashCode {
  final _this = this as GameState;
  return Object.hash(runtimeType,_this.config,_this.snapshot,_this.board,_this.phase,_this.outcome,_this.lastMarbleId,const DeepCollectionEquality().hash(_this.history),const DeepCollectionEquality().hash(_this.undoStack),_this.turnDeadline,_this.pausedRemaining,_this.isPaused,_this.invalidTap,_this.invalidTapCount);
}

@override
String toString() {
  final _this = this as GameState;
  return 'GameState(config: ${_this.config}, snapshot: ${_this.snapshot}, board: ${_this.board}, phase: ${_this.phase}, outcome: ${_this.outcome}, lastMarbleId: ${_this.lastMarbleId}, history: ${_this.history}, undoStack: ${_this.undoStack}, turnDeadline: ${_this.turnDeadline}, pausedRemaining: ${_this.pausedRemaining}, isPaused: ${_this.isPaused}, invalidTap: ${_this.invalidTap}, invalidTapCount: ${_this.invalidTapCount})';
}


}

/// @nodoc
abstract mixin class $GameStateCopyWith<$Res>  {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) _then) = _$GameStateCopyWithImpl;
@useResult
$Res call({
 GameConfig config, GameSnapshot snapshot, Board board, GamePhase phase, GameOutcome outcome, int? lastMarbleId, List<HistoryEntry> history, List<GameSnapshot> undoStack, DateTime? turnDeadline, Duration? pausedRemaining, bool isPaused, Position? invalidTap, int invalidTapCount
});


$GameConfigCopyWith<$Res> get config;$GameSnapshotCopyWith<$Res> get snapshot;$GameOutcomeCopyWith<$Res> get outcome;

}
/// @nodoc
class _$GameStateCopyWithImpl<$Res>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._self, this._then);

  final GameState _self;
  final $Res Function(GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = null,Object? snapshot = null,Object? board = null,Object? phase = null,Object? outcome = null,Object? lastMarbleId = freezed,Object? history = null,Object? undoStack = null,Object? turnDeadline = freezed,Object? pausedRemaining = freezed,Object? isPaused = null,Object? invalidTap = freezed,Object? invalidTapCount = null,}) {
  return _then(GameState(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as GameConfig,snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as GameSnapshot,board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as Board,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as GamePhase,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as GameOutcome,lastMarbleId: freezed == lastMarbleId ? _self.lastMarbleId : lastMarbleId // ignore: cast_nullable_to_non_nullable
as int?,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntry>,undoStack: null == undoStack ? _self.undoStack : undoStack // ignore: cast_nullable_to_non_nullable
as List<GameSnapshot>,turnDeadline: freezed == turnDeadline ? _self.turnDeadline : turnDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedRemaining: freezed == pausedRemaining ? _self.pausedRemaining : pausedRemaining // ignore: cast_nullable_to_non_nullable
as Duration?,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,invalidTap: freezed == invalidTap ? _self.invalidTap : invalidTap // ignore: cast_nullable_to_non_nullable
as Position?,invalidTapCount: null == invalidTapCount ? _self.invalidTapCount : invalidTapCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res> get config {
  
  return $GameConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSnapshotCopyWith<$Res> get snapshot {
  
  return $GameSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameOutcomeCopyWith<$Res> get outcome {
  
  return $GameOutcomeCopyWith<$Res>(_self.outcome, (value) {
    return _then(_self.copyWith(outcome: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameState value)  $default,){
final _that = this;
switch (_that) {
case _GameState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameState value)?  $default,){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameConfig config,  GameSnapshot snapshot,  Board board,  GamePhase phase,  GameOutcome outcome,  int? lastMarbleId,  List<HistoryEntry> history,  List<GameSnapshot> undoStack,  DateTime? turnDeadline,  Duration? pausedRemaining,  bool isPaused,  Position? invalidTap,  int invalidTapCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.config,_that.snapshot,_that.board,_that.phase,_that.outcome,_that.lastMarbleId,_that.history,_that.undoStack,_that.turnDeadline,_that.pausedRemaining,_that.isPaused,_that.invalidTap,_that.invalidTapCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameConfig config,  GameSnapshot snapshot,  Board board,  GamePhase phase,  GameOutcome outcome,  int? lastMarbleId,  List<HistoryEntry> history,  List<GameSnapshot> undoStack,  DateTime? turnDeadline,  Duration? pausedRemaining,  bool isPaused,  Position? invalidTap,  int invalidTapCount)  $default,) {final _that = this;
switch (_that) {
case _GameState():
return $default(_that.config,_that.snapshot,_that.board,_that.phase,_that.outcome,_that.lastMarbleId,_that.history,_that.undoStack,_that.turnDeadline,_that.pausedRemaining,_that.isPaused,_that.invalidTap,_that.invalidTapCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameConfig config,  GameSnapshot snapshot,  Board board,  GamePhase phase,  GameOutcome outcome,  int? lastMarbleId,  List<HistoryEntry> history,  List<GameSnapshot> undoStack,  DateTime? turnDeadline,  Duration? pausedRemaining,  bool isPaused,  Position? invalidTap,  int invalidTapCount)?  $default,) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.config,_that.snapshot,_that.board,_that.phase,_that.outcome,_that.lastMarbleId,_that.history,_that.undoStack,_that.turnDeadline,_that.pausedRemaining,_that.isPaused,_that.invalidTap,_that.invalidTapCount);case _:
  return null;

}
}

}

/// @nodoc


class _GameState extends GameState {
  const _GameState({required this.config, required this.snapshot, required this.board, this.phase = GamePhase.awaitingInput, this.outcome = const GameOutcome.ongoing(), this.lastMarbleId,  List<HistoryEntry> history = const <HistoryEntry>[],  List<GameSnapshot> undoStack = const <GameSnapshot>[], this.turnDeadline, this.pausedRemaining, this.isPaused = false, this.invalidTap, this.invalidTapCount = 0}): _history = history,_undoStack = undoStack,super._();
  

@override final  GameConfig config;
/// Authoritative rules state for the turn being played.
@override final  GameSnapshot snapshot;
/// Board shown on screen. Differs from `snapshot.board` while a move is
/// animating (after the drop, then after the rotation).
@override final  Board board;
@override@JsonKey() final  GamePhase phase;
@override@JsonKey() final  GameOutcome outcome;
/// Id of the most recently placed marble, for highlighting.
@override final  int? lastMarbleId;
 final  List<HistoryEntry> _history;
@override@JsonKey() List<HistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

/// Snapshot before each history entry (same length as [history]).
 final  List<GameSnapshot> _undoStack;
/// Snapshot before each history entry (same length as [history]).
@override@JsonKey() List<GameSnapshot> get undoStack {
  if (_undoStack is EqualUnmodifiableListView) return _undoStack;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_undoStack);
}

/// When the current human turn times out. `null` when no timer runs.
@override final  DateTime? turnDeadline;
/// Time left on the turn while paused.
@override final  Duration? pausedRemaining;
@override@JsonKey() final  bool isPaused;
/// Last rejected tap; [invalidTapCount] changes on every rejection so the
/// UI can replay its shake animation.
@override final  Position? invalidTap;
@override@JsonKey() final  int invalidTapCount;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateCopyWith<_GameState> get copyWith => __$GameStateCopyWithImpl<_GameState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameState&&(identical(other.config, config) || other.config == config)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.board, board) || other.board == board)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.lastMarbleId, lastMarbleId) || other.lastMarbleId == lastMarbleId)&&const DeepCollectionEquality().equals(other.history, _history)&&const DeepCollectionEquality().equals(other.undoStack, _undoStack)&&(identical(other.turnDeadline, turnDeadline) || other.turnDeadline == turnDeadline)&&(identical(other.pausedRemaining, pausedRemaining) || other.pausedRemaining == pausedRemaining)&&(identical(other.isPaused, isPaused) || other.isPaused == isPaused)&&(identical(other.invalidTap, invalidTap) || other.invalidTap == invalidTap)&&(identical(other.invalidTapCount, invalidTapCount) || other.invalidTapCount == invalidTapCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,config,snapshot,board,phase,outcome,lastMarbleId,const DeepCollectionEquality().hash(_history),const DeepCollectionEquality().hash(_undoStack),turnDeadline,pausedRemaining,isPaused,invalidTap,invalidTapCount);
}

@override
String toString() {
    return 'GameState(config: $config, snapshot: $snapshot, board: $board, phase: $phase, outcome: $outcome, lastMarbleId: $lastMarbleId, history: $history, undoStack: $undoStack, turnDeadline: $turnDeadline, pausedRemaining: $pausedRemaining, isPaused: $isPaused, invalidTap: $invalidTap, invalidTapCount: $invalidTapCount)';
}


}

/// @nodoc
abstract mixin class _$GameStateCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory _$GameStateCopyWith(_GameState value, $Res Function(_GameState) _then) = __$GameStateCopyWithImpl;
@override @useResult
$Res call({
 GameConfig config, GameSnapshot snapshot, Board board, GamePhase phase, GameOutcome outcome, int? lastMarbleId, List<HistoryEntry> history, List<GameSnapshot> undoStack, DateTime? turnDeadline, Duration? pausedRemaining, bool isPaused, Position? invalidTap, int invalidTapCount
});


@override $GameConfigCopyWith<$Res> get config;@override $GameSnapshotCopyWith<$Res> get snapshot;@override $GameOutcomeCopyWith<$Res> get outcome;

}
/// @nodoc
class __$GameStateCopyWithImpl<$Res>
    implements _$GameStateCopyWith<$Res> {
  __$GameStateCopyWithImpl(this._self, this._then);

  final _GameState _self;
  final $Res Function(_GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,Object? snapshot = null,Object? board = null,Object? phase = null,Object? outcome = null,Object? lastMarbleId = freezed,Object? history = null,Object? undoStack = null,Object? turnDeadline = freezed,Object? pausedRemaining = freezed,Object? isPaused = null,Object? invalidTap = freezed,Object? invalidTapCount = null,}) {
  return _then(_GameState(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as GameConfig,snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as GameSnapshot,board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as Board,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as GamePhase,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as GameOutcome,lastMarbleId: freezed == lastMarbleId ? _self.lastMarbleId : lastMarbleId // ignore: cast_nullable_to_non_nullable
as int?,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntry>,undoStack: null == undoStack ? _self._undoStack : undoStack // ignore: cast_nullable_to_non_nullable
as List<GameSnapshot>,turnDeadline: freezed == turnDeadline ? _self.turnDeadline : turnDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedRemaining: freezed == pausedRemaining ? _self.pausedRemaining : pausedRemaining // ignore: cast_nullable_to_non_nullable
as Duration?,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,invalidTap: freezed == invalidTap ? _self.invalidTap : invalidTap // ignore: cast_nullable_to_non_nullable
as Position?,invalidTapCount: null == invalidTapCount ? _self.invalidTapCount : invalidTapCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res> get config {
  
  return $GameConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSnapshotCopyWith<$Res> get snapshot {
  
  return $GameSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameOutcomeCopyWith<$Res> get outcome {
  
  return $GameOutcomeCopyWith<$Res>(_self.outcome, (value) {
    return _then(_self.copyWith(outcome: value));
  });
}
}

// dart format on
