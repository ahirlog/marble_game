// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameSnapshot {

 Board get board; Player get currentPlayer;/// Id given to the next placed marble.
 int get nextMarbleId;/// 1-based number of the turn about to be played.
 int get turn;
/// Create a copy of GameSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSnapshotCopyWith<GameSnapshot> get copyWith => _$GameSnapshotCopyWithImpl<GameSnapshot>(this as GameSnapshot, _$identity);

  /// Serializes this GameSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSnapshot&&(identical(other.board, _this.board) || other.board == _this.board)&&(identical(other.currentPlayer, _this.currentPlayer) || other.currentPlayer == _this.currentPlayer)&&(identical(other.nextMarbleId, _this.nextMarbleId) || other.nextMarbleId == _this.nextMarbleId)&&(identical(other.turn, _this.turn) || other.turn == _this.turn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSnapshot;
  return Object.hash(runtimeType,_this.board,_this.currentPlayer,_this.nextMarbleId,_this.turn);
}

@override
String toString() {
  final _this = this as GameSnapshot;
  return 'GameSnapshot(board: ${_this.board}, currentPlayer: ${_this.currentPlayer}, nextMarbleId: ${_this.nextMarbleId}, turn: ${_this.turn})';
}


}

/// @nodoc
abstract mixin class $GameSnapshotCopyWith<$Res>  {
  factory $GameSnapshotCopyWith(GameSnapshot value, $Res Function(GameSnapshot) _then) = _$GameSnapshotCopyWithImpl;
@useResult
$Res call({
 Board board, Player currentPlayer, int nextMarbleId, int turn
});




}
/// @nodoc
class _$GameSnapshotCopyWithImpl<$Res>
    implements $GameSnapshotCopyWith<$Res> {
  _$GameSnapshotCopyWithImpl(this._self, this._then);

  final GameSnapshot _self;
  final $Res Function(GameSnapshot) _then;

/// Create a copy of GameSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? board = null,Object? currentPlayer = null,Object? nextMarbleId = null,Object? turn = null,}) {
  return _then(GameSnapshot(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as Board,currentPlayer: null == currentPlayer ? _self.currentPlayer : currentPlayer // ignore: cast_nullable_to_non_nullable
as Player,nextMarbleId: null == nextMarbleId ? _self.nextMarbleId : nextMarbleId // ignore: cast_nullable_to_non_nullable
as int,turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GameSnapshot].
extension GameSnapshotPatterns on GameSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _GameSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _GameSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Board board,  Player currentPlayer,  int nextMarbleId,  int turn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSnapshot() when $default != null:
return $default(_that.board,_that.currentPlayer,_that.nextMarbleId,_that.turn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Board board,  Player currentPlayer,  int nextMarbleId,  int turn)  $default,) {final _that = this;
switch (_that) {
case _GameSnapshot():
return $default(_that.board,_that.currentPlayer,_that.nextMarbleId,_that.turn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Board board,  Player currentPlayer,  int nextMarbleId,  int turn)?  $default,) {final _that = this;
switch (_that) {
case _GameSnapshot() when $default != null:
return $default(_that.board,_that.currentPlayer,_that.nextMarbleId,_that.turn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSnapshot implements GameSnapshot {
  const _GameSnapshot({required this.board, this.currentPlayer = Player.one, this.nextMarbleId = 0, this.turn = 1});
  factory _GameSnapshot.fromJson(Map<String, dynamic> json) => _$GameSnapshotFromJson(json);

@override final  Board board;
@override@JsonKey() final  Player currentPlayer;
/// Id given to the next placed marble.
@override@JsonKey() final  int nextMarbleId;
/// 1-based number of the turn about to be played.
@override@JsonKey() final  int turn;

/// Create a copy of GameSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSnapshotCopyWith<_GameSnapshot> get copyWith => __$GameSnapshotCopyWithImpl<_GameSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSnapshot&&(identical(other.board, board) || other.board == board)&&(identical(other.currentPlayer, currentPlayer) || other.currentPlayer == currentPlayer)&&(identical(other.nextMarbleId, nextMarbleId) || other.nextMarbleId == nextMarbleId)&&(identical(other.turn, turn) || other.turn == turn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,board,currentPlayer,nextMarbleId,turn);
}

@override
String toString() {
    return 'GameSnapshot(board: $board, currentPlayer: $currentPlayer, nextMarbleId: $nextMarbleId, turn: $turn)';
}


}

/// @nodoc
abstract mixin class _$GameSnapshotCopyWith<$Res> implements $GameSnapshotCopyWith<$Res> {
  factory _$GameSnapshotCopyWith(_GameSnapshot value, $Res Function(_GameSnapshot) _then) = __$GameSnapshotCopyWithImpl;
@override @useResult
$Res call({
 Board board, Player currentPlayer, int nextMarbleId, int turn
});




}
/// @nodoc
class __$GameSnapshotCopyWithImpl<$Res>
    implements _$GameSnapshotCopyWith<$Res> {
  __$GameSnapshotCopyWithImpl(this._self, this._then);

  final _GameSnapshot _self;
  final $Res Function(_GameSnapshot) _then;

/// Create a copy of GameSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? board = null,Object? currentPlayer = null,Object? nextMarbleId = null,Object? turn = null,}) {
  return _then(_GameSnapshot(
board: null == board ? _self.board : board // ignore: cast_nullable_to_non_nullable
as Board,currentPlayer: null == currentPlayer ? _self.currentPlayer : currentPlayer // ignore: cast_nullable_to_non_nullable
as Player,nextMarbleId: null == nextMarbleId ? _self.nextMarbleId : nextMarbleId // ignore: cast_nullable_to_non_nullable
as int,turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
