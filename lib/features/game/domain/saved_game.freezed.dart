// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedGame {

 GameConfig get config; GameSnapshot get snapshot; List<HistoryEntry> get history; List<GameSnapshot> get undoStack;
/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedGameCopyWith<SavedGame> get copyWith => _$SavedGameCopyWithImpl<SavedGame>(this as SavedGame, _$identity);

  /// Serializes this SavedGame to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavedGame;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedGame&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.snapshot, _this.snapshot) || other.snapshot == _this.snapshot)&&const DeepCollectionEquality().equals(other.history, _this.history)&&const DeepCollectionEquality().equals(other.undoStack, _this.undoStack));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavedGame;
  return Object.hash(runtimeType,_this.config,_this.snapshot,const DeepCollectionEquality().hash(_this.history),const DeepCollectionEquality().hash(_this.undoStack));
}

@override
String toString() {
  final _this = this as SavedGame;
  return 'SavedGame(config: ${_this.config}, snapshot: ${_this.snapshot}, history: ${_this.history}, undoStack: ${_this.undoStack})';
}


}

/// @nodoc
abstract mixin class $SavedGameCopyWith<$Res>  {
  factory $SavedGameCopyWith(SavedGame value, $Res Function(SavedGame) _then) = _$SavedGameCopyWithImpl;
@useResult
$Res call({
 GameConfig config, GameSnapshot snapshot, List<HistoryEntry> history, List<GameSnapshot> undoStack
});


$GameConfigCopyWith<$Res> get config;$GameSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class _$SavedGameCopyWithImpl<$Res>
    implements $SavedGameCopyWith<$Res> {
  _$SavedGameCopyWithImpl(this._self, this._then);

  final SavedGame _self;
  final $Res Function(SavedGame) _then;

/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = null,Object? snapshot = null,Object? history = null,Object? undoStack = null,}) {
  return _then(SavedGame(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as GameConfig,snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as GameSnapshot,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntry>,undoStack: null == undoStack ? _self.undoStack : undoStack // ignore: cast_nullable_to_non_nullable
as List<GameSnapshot>,
  ));
}
/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res> get config {
  
  return $GameConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSnapshotCopyWith<$Res> get snapshot {
  
  return $GameSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavedGame].
extension SavedGamePatterns on SavedGame {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedGame value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedGame() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedGame value)  $default,){
final _that = this;
switch (_that) {
case _SavedGame():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedGame value)?  $default,){
final _that = this;
switch (_that) {
case _SavedGame() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameConfig config,  GameSnapshot snapshot,  List<HistoryEntry> history,  List<GameSnapshot> undoStack)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedGame() when $default != null:
return $default(_that.config,_that.snapshot,_that.history,_that.undoStack);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameConfig config,  GameSnapshot snapshot,  List<HistoryEntry> history,  List<GameSnapshot> undoStack)  $default,) {final _that = this;
switch (_that) {
case _SavedGame():
return $default(_that.config,_that.snapshot,_that.history,_that.undoStack);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameConfig config,  GameSnapshot snapshot,  List<HistoryEntry> history,  List<GameSnapshot> undoStack)?  $default,) {final _that = this;
switch (_that) {
case _SavedGame() when $default != null:
return $default(_that.config,_that.snapshot,_that.history,_that.undoStack);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SavedGame implements SavedGame {
  const _SavedGame({required this.config, required this.snapshot,  List<HistoryEntry> history = const <HistoryEntry>[],  List<GameSnapshot> undoStack = const <GameSnapshot>[]}): _history = history,_undoStack = undoStack;
  factory _SavedGame.fromJson(Map<String, dynamic> json) => _$SavedGameFromJson(json);

@override final  GameConfig config;
@override final  GameSnapshot snapshot;
 final  List<HistoryEntry> _history;
@override@JsonKey() List<HistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

 final  List<GameSnapshot> _undoStack;
@override@JsonKey() List<GameSnapshot> get undoStack {
  if (_undoStack is EqualUnmodifiableListView) return _undoStack;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_undoStack);
}


/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedGameCopyWith<_SavedGame> get copyWith => __$SavedGameCopyWithImpl<_SavedGame>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedGameToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedGame&&(identical(other.config, config) || other.config == config)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&const DeepCollectionEquality().equals(other.history, _history)&&const DeepCollectionEquality().equals(other.undoStack, _undoStack));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,config,snapshot,const DeepCollectionEquality().hash(_history),const DeepCollectionEquality().hash(_undoStack));
}

@override
String toString() {
    return 'SavedGame(config: $config, snapshot: $snapshot, history: $history, undoStack: $undoStack)';
}


}

/// @nodoc
abstract mixin class _$SavedGameCopyWith<$Res> implements $SavedGameCopyWith<$Res> {
  factory _$SavedGameCopyWith(_SavedGame value, $Res Function(_SavedGame) _then) = __$SavedGameCopyWithImpl;
@override @useResult
$Res call({
 GameConfig config, GameSnapshot snapshot, List<HistoryEntry> history, List<GameSnapshot> undoStack
});


@override $GameConfigCopyWith<$Res> get config;@override $GameSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class __$SavedGameCopyWithImpl<$Res>
    implements _$SavedGameCopyWith<$Res> {
  __$SavedGameCopyWithImpl(this._self, this._then);

  final _SavedGame _self;
  final $Res Function(_SavedGame) _then;

/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,Object? snapshot = null,Object? history = null,Object? undoStack = null,}) {
  return _then(_SavedGame(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as GameConfig,snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as GameSnapshot,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntry>,undoStack: null == undoStack ? _self._undoStack : undoStack // ignore: cast_nullable_to_non_nullable
as List<GameSnapshot>,
  ));
}

/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameConfigCopyWith<$Res> get config {
  
  return $GameConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of SavedGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSnapshotCopyWith<$Res> get snapshot {
  
  return $GameSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

// dart format on
