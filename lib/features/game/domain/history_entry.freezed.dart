// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
HistoryEntry _$HistoryEntryFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'placed':
          return PlacedEntry.fromJson(
            json
          );
                case 'skipped':
          return SkippedEntry.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'HistoryEntry',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$HistoryEntry {

 int get turn; Player get player;
/// Create a copy of HistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryEntryCopyWith<HistoryEntry> get copyWith => _$HistoryEntryCopyWithImpl<HistoryEntry>(this as HistoryEntry, _$identity);

  /// Serializes this HistoryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HistoryEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryEntry&&(identical(other.turn, _this.turn) || other.turn == _this.turn)&&(identical(other.player, _this.player) || other.player == _this.player));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HistoryEntry;
  return Object.hash(runtimeType,_this.turn,_this.player);
}

@override
String toString() {
  final _this = this as HistoryEntry;
  return 'HistoryEntry(turn: ${_this.turn}, player: ${_this.player})';
}


}

/// @nodoc
abstract mixin class $HistoryEntryCopyWith<$Res>  {
  factory $HistoryEntryCopyWith(HistoryEntry value, $Res Function(HistoryEntry) _then) = _$HistoryEntryCopyWithImpl;
@useResult
$Res call({
 int turn, Player player
});




}
/// @nodoc
class _$HistoryEntryCopyWithImpl<$Res>
    implements $HistoryEntryCopyWith<$Res> {
  _$HistoryEntryCopyWithImpl(this._self, this._then);

  final HistoryEntry _self;
  final $Res Function(HistoryEntry) _then;

/// Create a copy of HistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? turn = null,Object? player = null,}) {
  return _then(_self.copyWith(
turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as int,player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as Player,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryEntry].
extension HistoryEntryPatterns on HistoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlacedEntry value)?  placed,TResult Function( SkippedEntry value)?  skipped,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlacedEntry() when placed != null:
return placed(_that);case SkippedEntry() when skipped != null:
return skipped(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlacedEntry value)  placed,required TResult Function( SkippedEntry value)  skipped,}){
final _that = this;
switch (_that) {
case PlacedEntry():
return placed(_that);case SkippedEntry():
return skipped(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlacedEntry value)?  placed,TResult? Function( SkippedEntry value)?  skipped,}){
final _that = this;
switch (_that) {
case PlacedEntry() when placed != null:
return placed(_that);case SkippedEntry() when skipped != null:
return skipped(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int turn,  Player player,  Position position,  bool auto)?  placed,TResult Function( int turn,  Player player)?  skipped,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlacedEntry() when placed != null:
return placed(_that.turn,_that.player,_that.position,_that.auto);case SkippedEntry() when skipped != null:
return skipped(_that.turn,_that.player);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int turn,  Player player,  Position position,  bool auto)  placed,required TResult Function( int turn,  Player player)  skipped,}) {final _that = this;
switch (_that) {
case PlacedEntry():
return placed(_that.turn,_that.player,_that.position,_that.auto);case SkippedEntry():
return skipped(_that.turn,_that.player);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int turn,  Player player,  Position position,  bool auto)?  placed,TResult? Function( int turn,  Player player)?  skipped,}) {final _that = this;
switch (_that) {
case PlacedEntry() when placed != null:
return placed(_that.turn,_that.player,_that.position,_that.auto);case SkippedEntry() when skipped != null:
return skipped(_that.turn,_that.player);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PlacedEntry extends HistoryEntry {
  const PlacedEntry({required this.turn, required this.player, required this.position, this.auto = false,  String? $type}): $type = $type ?? 'placed',super._();
  factory PlacedEntry.fromJson(Map<String, dynamic> json) => _$PlacedEntryFromJson(json);

@override final  int turn;
@override final  Player player;
 final  Position position;
@JsonKey() final  bool auto;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of HistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacedEntryCopyWith<PlacedEntry> get copyWith => _$PlacedEntryCopyWithImpl<PlacedEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlacedEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacedEntry&&(identical(other.turn, turn) || other.turn == turn)&&(identical(other.player, player) || other.player == player)&&(identical(other.position, position) || other.position == position)&&(identical(other.auto, auto) || other.auto == auto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,turn,player,position,auto);
}

@override
String toString() {
    return 'HistoryEntry.placed(turn: $turn, player: $player, position: $position, auto: $auto)';
}


}

/// @nodoc
abstract mixin class $PlacedEntryCopyWith<$Res> implements $HistoryEntryCopyWith<$Res> {
  factory $PlacedEntryCopyWith(PlacedEntry value, $Res Function(PlacedEntry) _then) = _$PlacedEntryCopyWithImpl;
@override @useResult
$Res call({
 int turn, Player player, Position position, bool auto
});




}
/// @nodoc
class _$PlacedEntryCopyWithImpl<$Res>
    implements $PlacedEntryCopyWith<$Res> {
  _$PlacedEntryCopyWithImpl(this._self, this._then);

  final PlacedEntry _self;
  final $Res Function(PlacedEntry) _then;

/// Create a copy of HistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? turn = null,Object? player = null,Object? position = null,Object? auto = null,}) {
  return _then(PlacedEntry(
turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as int,player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as Player,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,auto: null == auto ? _self.auto : auto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SkippedEntry extends HistoryEntry {
  const SkippedEntry({required this.turn, required this.player,  String? $type}): $type = $type ?? 'skipped',super._();
  factory SkippedEntry.fromJson(Map<String, dynamic> json) => _$SkippedEntryFromJson(json);

@override final  int turn;
@override final  Player player;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of HistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkippedEntryCopyWith<SkippedEntry> get copyWith => _$SkippedEntryCopyWithImpl<SkippedEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkippedEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SkippedEntry&&(identical(other.turn, turn) || other.turn == turn)&&(identical(other.player, player) || other.player == player));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,turn,player);
}

@override
String toString() {
    return 'HistoryEntry.skipped(turn: $turn, player: $player)';
}


}

/// @nodoc
abstract mixin class $SkippedEntryCopyWith<$Res> implements $HistoryEntryCopyWith<$Res> {
  factory $SkippedEntryCopyWith(SkippedEntry value, $Res Function(SkippedEntry) _then) = _$SkippedEntryCopyWithImpl;
@override @useResult
$Res call({
 int turn, Player player
});




}
/// @nodoc
class _$SkippedEntryCopyWithImpl<$Res>
    implements $SkippedEntryCopyWith<$Res> {
  _$SkippedEntryCopyWithImpl(this._self, this._then);

  final SkippedEntry _self;
  final $Res Function(SkippedEntry) _then;

/// Create a copy of HistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? turn = null,Object? player = null,}) {
  return _then(SkippedEntry(
turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as int,player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as Player,
  ));
}


}

// dart format on
