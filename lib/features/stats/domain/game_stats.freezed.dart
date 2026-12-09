// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PvpStats {

 int get games; int get playerOneWins; int get playerTwoWins; int get draws;
/// Create a copy of PvpStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PvpStatsCopyWith<PvpStats> get copyWith => _$PvpStatsCopyWithImpl<PvpStats>(this as PvpStats, _$identity);

  /// Serializes this PvpStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PvpStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PvpStats&&(identical(other.games, _this.games) || other.games == _this.games)&&(identical(other.playerOneWins, _this.playerOneWins) || other.playerOneWins == _this.playerOneWins)&&(identical(other.playerTwoWins, _this.playerTwoWins) || other.playerTwoWins == _this.playerTwoWins)&&(identical(other.draws, _this.draws) || other.draws == _this.draws));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PvpStats;
  return Object.hash(runtimeType,_this.games,_this.playerOneWins,_this.playerTwoWins,_this.draws);
}

@override
String toString() {
  final _this = this as PvpStats;
  return 'PvpStats(games: ${_this.games}, playerOneWins: ${_this.playerOneWins}, playerTwoWins: ${_this.playerTwoWins}, draws: ${_this.draws})';
}


}

/// @nodoc
abstract mixin class $PvpStatsCopyWith<$Res>  {
  factory $PvpStatsCopyWith(PvpStats value, $Res Function(PvpStats) _then) = _$PvpStatsCopyWithImpl;
@useResult
$Res call({
 int games, int playerOneWins, int playerTwoWins, int draws
});




}
/// @nodoc
class _$PvpStatsCopyWithImpl<$Res>
    implements $PvpStatsCopyWith<$Res> {
  _$PvpStatsCopyWithImpl(this._self, this._then);

  final PvpStats _self;
  final $Res Function(PvpStats) _then;

/// Create a copy of PvpStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? games = null,Object? playerOneWins = null,Object? playerTwoWins = null,Object? draws = null,}) {
  return _then(PvpStats(
games: null == games ? _self.games : games // ignore: cast_nullable_to_non_nullable
as int,playerOneWins: null == playerOneWins ? _self.playerOneWins : playerOneWins // ignore: cast_nullable_to_non_nullable
as int,playerTwoWins: null == playerTwoWins ? _self.playerTwoWins : playerTwoWins // ignore: cast_nullable_to_non_nullable
as int,draws: null == draws ? _self.draws : draws // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PvpStats].
extension PvpStatsPatterns on PvpStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PvpStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PvpStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PvpStats value)  $default,){
final _that = this;
switch (_that) {
case _PvpStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PvpStats value)?  $default,){
final _that = this;
switch (_that) {
case _PvpStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int games,  int playerOneWins,  int playerTwoWins,  int draws)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PvpStats() when $default != null:
return $default(_that.games,_that.playerOneWins,_that.playerTwoWins,_that.draws);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int games,  int playerOneWins,  int playerTwoWins,  int draws)  $default,) {final _that = this;
switch (_that) {
case _PvpStats():
return $default(_that.games,_that.playerOneWins,_that.playerTwoWins,_that.draws);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int games,  int playerOneWins,  int playerTwoWins,  int draws)?  $default,) {final _that = this;
switch (_that) {
case _PvpStats() when $default != null:
return $default(_that.games,_that.playerOneWins,_that.playerTwoWins,_that.draws);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PvpStats implements PvpStats {
  const _PvpStats({this.games = 0, this.playerOneWins = 0, this.playerTwoWins = 0, this.draws = 0});
  factory _PvpStats.fromJson(Map<String, dynamic> json) => _$PvpStatsFromJson(json);

@override@JsonKey() final  int games;
@override@JsonKey() final  int playerOneWins;
@override@JsonKey() final  int playerTwoWins;
@override@JsonKey() final  int draws;

/// Create a copy of PvpStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PvpStatsCopyWith<_PvpStats> get copyWith => __$PvpStatsCopyWithImpl<_PvpStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PvpStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PvpStats&&(identical(other.games, games) || other.games == games)&&(identical(other.playerOneWins, playerOneWins) || other.playerOneWins == playerOneWins)&&(identical(other.playerTwoWins, playerTwoWins) || other.playerTwoWins == playerTwoWins)&&(identical(other.draws, draws) || other.draws == draws));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,games,playerOneWins,playerTwoWins,draws);
}

@override
String toString() {
    return 'PvpStats(games: $games, playerOneWins: $playerOneWins, playerTwoWins: $playerTwoWins, draws: $draws)';
}


}

/// @nodoc
abstract mixin class _$PvpStatsCopyWith<$Res> implements $PvpStatsCopyWith<$Res> {
  factory _$PvpStatsCopyWith(_PvpStats value, $Res Function(_PvpStats) _then) = __$PvpStatsCopyWithImpl;
@override @useResult
$Res call({
 int games, int playerOneWins, int playerTwoWins, int draws
});




}
/// @nodoc
class __$PvpStatsCopyWithImpl<$Res>
    implements _$PvpStatsCopyWith<$Res> {
  __$PvpStatsCopyWithImpl(this._self, this._then);

  final _PvpStats _self;
  final $Res Function(_PvpStats) _then;

/// Create a copy of PvpStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? games = null,Object? playerOneWins = null,Object? playerTwoWins = null,Object? draws = null,}) {
  return _then(_PvpStats(
games: null == games ? _self.games : games // ignore: cast_nullable_to_non_nullable
as int,playerOneWins: null == playerOneWins ? _self.playerOneWins : playerOneWins // ignore: cast_nullable_to_non_nullable
as int,playerTwoWins: null == playerTwoWins ? _self.playerTwoWins : playerTwoWins // ignore: cast_nullable_to_non_nullable
as int,draws: null == draws ? _self.draws : draws // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CpuStats {

 int get wins; int get losses; int get draws; int get currentStreak; int get bestStreak;/// Fewest turns (both players) in a won game.
 int? get fastestWinTurns;
/// Create a copy of CpuStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CpuStatsCopyWith<CpuStats> get copyWith => _$CpuStatsCopyWithImpl<CpuStats>(this as CpuStats, _$identity);

  /// Serializes this CpuStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CpuStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CpuStats&&(identical(other.wins, _this.wins) || other.wins == _this.wins)&&(identical(other.losses, _this.losses) || other.losses == _this.losses)&&(identical(other.draws, _this.draws) || other.draws == _this.draws)&&(identical(other.currentStreak, _this.currentStreak) || other.currentStreak == _this.currentStreak)&&(identical(other.bestStreak, _this.bestStreak) || other.bestStreak == _this.bestStreak)&&(identical(other.fastestWinTurns, _this.fastestWinTurns) || other.fastestWinTurns == _this.fastestWinTurns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CpuStats;
  return Object.hash(runtimeType,_this.wins,_this.losses,_this.draws,_this.currentStreak,_this.bestStreak,_this.fastestWinTurns);
}

@override
String toString() {
  final _this = this as CpuStats;
  return 'CpuStats(wins: ${_this.wins}, losses: ${_this.losses}, draws: ${_this.draws}, currentStreak: ${_this.currentStreak}, bestStreak: ${_this.bestStreak}, fastestWinTurns: ${_this.fastestWinTurns})';
}


}

/// @nodoc
abstract mixin class $CpuStatsCopyWith<$Res>  {
  factory $CpuStatsCopyWith(CpuStats value, $Res Function(CpuStats) _then) = _$CpuStatsCopyWithImpl;
@useResult
$Res call({
 int wins, int losses, int draws, int currentStreak, int bestStreak, int? fastestWinTurns
});




}
/// @nodoc
class _$CpuStatsCopyWithImpl<$Res>
    implements $CpuStatsCopyWith<$Res> {
  _$CpuStatsCopyWithImpl(this._self, this._then);

  final CpuStats _self;
  final $Res Function(CpuStats) _then;

/// Create a copy of CpuStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wins = null,Object? losses = null,Object? draws = null,Object? currentStreak = null,Object? bestStreak = null,Object? fastestWinTurns = freezed,}) {
  return _then(CpuStats(
wins: null == wins ? _self.wins : wins // ignore: cast_nullable_to_non_nullable
as int,losses: null == losses ? _self.losses : losses // ignore: cast_nullable_to_non_nullable
as int,draws: null == draws ? _self.draws : draws // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,fastestWinTurns: freezed == fastestWinTurns ? _self.fastestWinTurns : fastestWinTurns // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CpuStats].
extension CpuStatsPatterns on CpuStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CpuStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CpuStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CpuStats value)  $default,){
final _that = this;
switch (_that) {
case _CpuStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CpuStats value)?  $default,){
final _that = this;
switch (_that) {
case _CpuStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wins,  int losses,  int draws,  int currentStreak,  int bestStreak,  int? fastestWinTurns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CpuStats() when $default != null:
return $default(_that.wins,_that.losses,_that.draws,_that.currentStreak,_that.bestStreak,_that.fastestWinTurns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wins,  int losses,  int draws,  int currentStreak,  int bestStreak,  int? fastestWinTurns)  $default,) {final _that = this;
switch (_that) {
case _CpuStats():
return $default(_that.wins,_that.losses,_that.draws,_that.currentStreak,_that.bestStreak,_that.fastestWinTurns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wins,  int losses,  int draws,  int currentStreak,  int bestStreak,  int? fastestWinTurns)?  $default,) {final _that = this;
switch (_that) {
case _CpuStats() when $default != null:
return $default(_that.wins,_that.losses,_that.draws,_that.currentStreak,_that.bestStreak,_that.fastestWinTurns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CpuStats extends CpuStats {
  const _CpuStats({this.wins = 0, this.losses = 0, this.draws = 0, this.currentStreak = 0, this.bestStreak = 0, this.fastestWinTurns}): super._();
  factory _CpuStats.fromJson(Map<String, dynamic> json) => _$CpuStatsFromJson(json);

@override@JsonKey() final  int wins;
@override@JsonKey() final  int losses;
@override@JsonKey() final  int draws;
@override@JsonKey() final  int currentStreak;
@override@JsonKey() final  int bestStreak;
/// Fewest turns (both players) in a won game.
@override final  int? fastestWinTurns;

/// Create a copy of CpuStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CpuStatsCopyWith<_CpuStats> get copyWith => __$CpuStatsCopyWithImpl<_CpuStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CpuStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CpuStats&&(identical(other.wins, wins) || other.wins == wins)&&(identical(other.losses, losses) || other.losses == losses)&&(identical(other.draws, draws) || other.draws == draws)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.fastestWinTurns, fastestWinTurns) || other.fastestWinTurns == fastestWinTurns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wins,losses,draws,currentStreak,bestStreak,fastestWinTurns);
}

@override
String toString() {
    return 'CpuStats(wins: $wins, losses: $losses, draws: $draws, currentStreak: $currentStreak, bestStreak: $bestStreak, fastestWinTurns: $fastestWinTurns)';
}


}

/// @nodoc
abstract mixin class _$CpuStatsCopyWith<$Res> implements $CpuStatsCopyWith<$Res> {
  factory _$CpuStatsCopyWith(_CpuStats value, $Res Function(_CpuStats) _then) = __$CpuStatsCopyWithImpl;
@override @useResult
$Res call({
 int wins, int losses, int draws, int currentStreak, int bestStreak, int? fastestWinTurns
});




}
/// @nodoc
class __$CpuStatsCopyWithImpl<$Res>
    implements _$CpuStatsCopyWith<$Res> {
  __$CpuStatsCopyWithImpl(this._self, this._then);

  final _CpuStats _self;
  final $Res Function(_CpuStats) _then;

/// Create a copy of CpuStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wins = null,Object? losses = null,Object? draws = null,Object? currentStreak = null,Object? bestStreak = null,Object? fastestWinTurns = freezed,}) {
  return _then(_CpuStats(
wins: null == wins ? _self.wins : wins // ignore: cast_nullable_to_non_nullable
as int,losses: null == losses ? _self.losses : losses // ignore: cast_nullable_to_non_nullable
as int,draws: null == draws ? _self.draws : draws // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,fastestWinTurns: freezed == fastestWinTurns ? _self.fastestWinTurns : fastestWinTurns // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$GameStats {

 PvpStats get pvp; Map<AiDifficulty, CpuStats> get cpu;
/// Create a copy of GameStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStatsCopyWith<GameStats> get copyWith => _$GameStatsCopyWithImpl<GameStats>(this as GameStats, _$identity);

  /// Serializes this GameStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameStats&&(identical(other.pvp, _this.pvp) || other.pvp == _this.pvp)&&const DeepCollectionEquality().equals(other.cpu, _this.cpu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameStats;
  return Object.hash(runtimeType,_this.pvp,const DeepCollectionEquality().hash(_this.cpu));
}

@override
String toString() {
  final _this = this as GameStats;
  return 'GameStats(pvp: ${_this.pvp}, cpu: ${_this.cpu})';
}


}

/// @nodoc
abstract mixin class $GameStatsCopyWith<$Res>  {
  factory $GameStatsCopyWith(GameStats value, $Res Function(GameStats) _then) = _$GameStatsCopyWithImpl;
@useResult
$Res call({
 PvpStats pvp, Map<AiDifficulty, CpuStats> cpu
});


$PvpStatsCopyWith<$Res> get pvp;

}
/// @nodoc
class _$GameStatsCopyWithImpl<$Res>
    implements $GameStatsCopyWith<$Res> {
  _$GameStatsCopyWithImpl(this._self, this._then);

  final GameStats _self;
  final $Res Function(GameStats) _then;

/// Create a copy of GameStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pvp = null,Object? cpu = null,}) {
  return _then(GameStats(
pvp: null == pvp ? _self.pvp : pvp // ignore: cast_nullable_to_non_nullable
as PvpStats,cpu: null == cpu ? _self.cpu : cpu // ignore: cast_nullable_to_non_nullable
as Map<AiDifficulty, CpuStats>,
  ));
}
/// Create a copy of GameStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PvpStatsCopyWith<$Res> get pvp {
  
  return $PvpStatsCopyWith<$Res>(_self.pvp, (value) {
    return _then(_self.copyWith(pvp: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameStats].
extension GameStatsPatterns on GameStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameStats value)  $default,){
final _that = this;
switch (_that) {
case _GameStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameStats value)?  $default,){
final _that = this;
switch (_that) {
case _GameStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PvpStats pvp,  Map<AiDifficulty, CpuStats> cpu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameStats() when $default != null:
return $default(_that.pvp,_that.cpu);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PvpStats pvp,  Map<AiDifficulty, CpuStats> cpu)  $default,) {final _that = this;
switch (_that) {
case _GameStats():
return $default(_that.pvp,_that.cpu);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PvpStats pvp,  Map<AiDifficulty, CpuStats> cpu)?  $default,) {final _that = this;
switch (_that) {
case _GameStats() when $default != null:
return $default(_that.pvp,_that.cpu);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameStats extends GameStats {
  const _GameStats({this.pvp = const PvpStats(),  Map<AiDifficulty, CpuStats> cpu = const <AiDifficulty, CpuStats>{}}): _cpu = cpu,super._();
  factory _GameStats.fromJson(Map<String, dynamic> json) => _$GameStatsFromJson(json);

@override@JsonKey() final  PvpStats pvp;
 final  Map<AiDifficulty, CpuStats> _cpu;
@override@JsonKey() Map<AiDifficulty, CpuStats> get cpu {
  if (_cpu is EqualUnmodifiableMapView) return _cpu;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_cpu);
}


/// Create a copy of GameStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStatsCopyWith<_GameStats> get copyWith => __$GameStatsCopyWithImpl<_GameStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameStats&&(identical(other.pvp, pvp) || other.pvp == pvp)&&const DeepCollectionEquality().equals(other.cpu, _cpu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pvp,const DeepCollectionEquality().hash(_cpu));
}

@override
String toString() {
    return 'GameStats(pvp: $pvp, cpu: $cpu)';
}


}

/// @nodoc
abstract mixin class _$GameStatsCopyWith<$Res> implements $GameStatsCopyWith<$Res> {
  factory _$GameStatsCopyWith(_GameStats value, $Res Function(_GameStats) _then) = __$GameStatsCopyWithImpl;
@override @useResult
$Res call({
 PvpStats pvp, Map<AiDifficulty, CpuStats> cpu
});


@override $PvpStatsCopyWith<$Res> get pvp;

}
/// @nodoc
class __$GameStatsCopyWithImpl<$Res>
    implements _$GameStatsCopyWith<$Res> {
  __$GameStatsCopyWithImpl(this._self, this._then);

  final _GameStats _self;
  final $Res Function(_GameStats) _then;

/// Create a copy of GameStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pvp = null,Object? cpu = null,}) {
  return _then(_GameStats(
pvp: null == pvp ? _self.pvp : pvp // ignore: cast_nullable_to_non_nullable
as PvpStats,cpu: null == cpu ? _self._cpu : cpu // ignore: cast_nullable_to_non_nullable
as Map<AiDifficulty, CpuStats>,
  ));
}

/// Create a copy of GameStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PvpStatsCopyWith<$Res> get pvp {
  
  return $PvpStatsCopyWith<$Res>(_self.pvp, (value) {
    return _then(_self.copyWith(pvp: value));
  });
}
}

// dart format on
