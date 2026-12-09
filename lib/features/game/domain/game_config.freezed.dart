// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameConfig {

 GameMode get mode; AiDifficulty get difficulty;/// Side controlled by the human in [GameMode.vsCpu]. Player one moves first.
 Player get humanPlayer;/// Turn length in seconds, `0` for no timer. (Not nullable: a JSON
/// `null` would deserialize back to the default.)
 int get turnSeconds; TimeoutBehavior get timeoutBehavior;
/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameConfigCopyWith<GameConfig> get copyWith => _$GameConfigCopyWithImpl<GameConfig>(this as GameConfig, _$identity);

  /// Serializes this GameConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameConfig&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.humanPlayer, _this.humanPlayer) || other.humanPlayer == _this.humanPlayer)&&(identical(other.turnSeconds, _this.turnSeconds) || other.turnSeconds == _this.turnSeconds)&&(identical(other.timeoutBehavior, _this.timeoutBehavior) || other.timeoutBehavior == _this.timeoutBehavior));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameConfig;
  return Object.hash(runtimeType,_this.mode,_this.difficulty,_this.humanPlayer,_this.turnSeconds,_this.timeoutBehavior);
}

@override
String toString() {
  final _this = this as GameConfig;
  return 'GameConfig(mode: ${_this.mode}, difficulty: ${_this.difficulty}, humanPlayer: ${_this.humanPlayer}, turnSeconds: ${_this.turnSeconds}, timeoutBehavior: ${_this.timeoutBehavior})';
}


}

/// @nodoc
abstract mixin class $GameConfigCopyWith<$Res>  {
  factory $GameConfigCopyWith(GameConfig value, $Res Function(GameConfig) _then) = _$GameConfigCopyWithImpl;
@useResult
$Res call({
 GameMode mode, AiDifficulty difficulty, Player humanPlayer, int turnSeconds, TimeoutBehavior timeoutBehavior
});




}
/// @nodoc
class _$GameConfigCopyWithImpl<$Res>
    implements $GameConfigCopyWith<$Res> {
  _$GameConfigCopyWithImpl(this._self, this._then);

  final GameConfig _self;
  final $Res Function(GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? difficulty = null,Object? humanPlayer = null,Object? turnSeconds = null,Object? timeoutBehavior = null,}) {
  return _then(GameConfig(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as GameMode,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as AiDifficulty,humanPlayer: null == humanPlayer ? _self.humanPlayer : humanPlayer // ignore: cast_nullable_to_non_nullable
as Player,turnSeconds: null == turnSeconds ? _self.turnSeconds : turnSeconds // ignore: cast_nullable_to_non_nullable
as int,timeoutBehavior: null == timeoutBehavior ? _self.timeoutBehavior : timeoutBehavior // ignore: cast_nullable_to_non_nullable
as TimeoutBehavior,
  ));
}

}


/// Adds pattern-matching-related methods to [GameConfig].
extension GameConfigPatterns on GameConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameConfig value)  $default,){
final _that = this;
switch (_that) {
case _GameConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameConfig value)?  $default,){
final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameMode mode,  AiDifficulty difficulty,  Player humanPlayer,  int turnSeconds,  TimeoutBehavior timeoutBehavior)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.mode,_that.difficulty,_that.humanPlayer,_that.turnSeconds,_that.timeoutBehavior);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameMode mode,  AiDifficulty difficulty,  Player humanPlayer,  int turnSeconds,  TimeoutBehavior timeoutBehavior)  $default,) {final _that = this;
switch (_that) {
case _GameConfig():
return $default(_that.mode,_that.difficulty,_that.humanPlayer,_that.turnSeconds,_that.timeoutBehavior);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameMode mode,  AiDifficulty difficulty,  Player humanPlayer,  int turnSeconds,  TimeoutBehavior timeoutBehavior)?  $default,) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.mode,_that.difficulty,_that.humanPlayer,_that.turnSeconds,_that.timeoutBehavior);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameConfig extends GameConfig {
  const _GameConfig({this.mode = GameMode.pvp, this.difficulty = AiDifficulty.medium, this.humanPlayer = Player.one, this.turnSeconds = GameConstants.defaultTurnSeconds, this.timeoutBehavior = TimeoutBehavior.skipTurn}): super._();
  factory _GameConfig.fromJson(Map<String, dynamic> json) => _$GameConfigFromJson(json);

@override@JsonKey() final  GameMode mode;
@override@JsonKey() final  AiDifficulty difficulty;
/// Side controlled by the human in [GameMode.vsCpu]. Player one moves first.
@override@JsonKey() final  Player humanPlayer;
/// Turn length in seconds, `0` for no timer. (Not nullable: a JSON
/// `null` would deserialize back to the default.)
@override@JsonKey() final  int turnSeconds;
@override@JsonKey() final  TimeoutBehavior timeoutBehavior;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameConfigCopyWith<_GameConfig> get copyWith => __$GameConfigCopyWithImpl<_GameConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameConfig&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.humanPlayer, humanPlayer) || other.humanPlayer == humanPlayer)&&(identical(other.turnSeconds, turnSeconds) || other.turnSeconds == turnSeconds)&&(identical(other.timeoutBehavior, timeoutBehavior) || other.timeoutBehavior == timeoutBehavior));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode,difficulty,humanPlayer,turnSeconds,timeoutBehavior);
}

@override
String toString() {
    return 'GameConfig(mode: $mode, difficulty: $difficulty, humanPlayer: $humanPlayer, turnSeconds: $turnSeconds, timeoutBehavior: $timeoutBehavior)';
}


}

/// @nodoc
abstract mixin class _$GameConfigCopyWith<$Res> implements $GameConfigCopyWith<$Res> {
  factory _$GameConfigCopyWith(_GameConfig value, $Res Function(_GameConfig) _then) = __$GameConfigCopyWithImpl;
@override @useResult
$Res call({
 GameMode mode, AiDifficulty difficulty, Player humanPlayer, int turnSeconds, TimeoutBehavior timeoutBehavior
});




}
/// @nodoc
class __$GameConfigCopyWithImpl<$Res>
    implements _$GameConfigCopyWith<$Res> {
  __$GameConfigCopyWithImpl(this._self, this._then);

  final _GameConfig _self;
  final $Res Function(_GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? difficulty = null,Object? humanPlayer = null,Object? turnSeconds = null,Object? timeoutBehavior = null,}) {
  return _then(_GameConfig(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as GameMode,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as AiDifficulty,humanPlayer: null == humanPlayer ? _self.humanPlayer : humanPlayer // ignore: cast_nullable_to_non_nullable
as Player,turnSeconds: null == turnSeconds ? _self.turnSeconds : turnSeconds // ignore: cast_nullable_to_non_nullable
as int,timeoutBehavior: null == timeoutBehavior ? _self.timeoutBehavior : timeoutBehavior // ignore: cast_nullable_to_non_nullable
as TimeoutBehavior,
  ));
}


}

// dart format on
