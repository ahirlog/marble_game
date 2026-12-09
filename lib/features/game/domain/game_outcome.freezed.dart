// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_outcome.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
GameOutcome _$GameOutcomeFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'ongoing':
          return OutcomeOngoing.fromJson(
            json
          );
                case 'win':
          return OutcomeWin.fromJson(
            json
          );
                case 'draw':
          return OutcomeDraw.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'GameOutcome',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$GameOutcome {



  /// Serializes this GameOutcome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameOutcome);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameOutcome()';
}


}

/// @nodoc
class $GameOutcomeCopyWith<$Res>  {
$GameOutcomeCopyWith(GameOutcome _, $Res Function(GameOutcome) __);
}


/// Adds pattern-matching-related methods to [GameOutcome].
extension GameOutcomePatterns on GameOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OutcomeOngoing value)?  ongoing,TResult Function( OutcomeWin value)?  win,TResult Function( OutcomeDraw value)?  draw,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OutcomeOngoing() when ongoing != null:
return ongoing(_that);case OutcomeWin() when win != null:
return win(_that);case OutcomeDraw() when draw != null:
return draw(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OutcomeOngoing value)  ongoing,required TResult Function( OutcomeWin value)  win,required TResult Function( OutcomeDraw value)  draw,}){
final _that = this;
switch (_that) {
case OutcomeOngoing():
return ongoing(_that);case OutcomeWin():
return win(_that);case OutcomeDraw():
return draw(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OutcomeOngoing value)?  ongoing,TResult? Function( OutcomeWin value)?  win,TResult? Function( OutcomeDraw value)?  draw,}){
final _that = this;
switch (_that) {
case OutcomeOngoing() when ongoing != null:
return ongoing(_that);case OutcomeWin() when win != null:
return win(_that);case OutcomeDraw() when draw != null:
return draw(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  ongoing,TResult Function( Player winner,  List<List<Position>> lines)?  win,TResult Function( DrawReason reason)?  draw,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OutcomeOngoing() when ongoing != null:
return ongoing();case OutcomeWin() when win != null:
return win(_that.winner,_that.lines);case OutcomeDraw() when draw != null:
return draw(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  ongoing,required TResult Function( Player winner,  List<List<Position>> lines)  win,required TResult Function( DrawReason reason)  draw,}) {final _that = this;
switch (_that) {
case OutcomeOngoing():
return ongoing();case OutcomeWin():
return win(_that.winner,_that.lines);case OutcomeDraw():
return draw(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  ongoing,TResult? Function( Player winner,  List<List<Position>> lines)?  win,TResult? Function( DrawReason reason)?  draw,}) {final _that = this;
switch (_that) {
case OutcomeOngoing() when ongoing != null:
return ongoing();case OutcomeWin() when win != null:
return win(_that.winner,_that.lines);case OutcomeDraw() when draw != null:
return draw(_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class OutcomeOngoing extends GameOutcome {
  const OutcomeOngoing({ String? $type}): $type = $type ?? 'ongoing',super._();
  factory OutcomeOngoing.fromJson(Map<String, dynamic> json) => _$OutcomeOngoingFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$OutcomeOngoingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OutcomeOngoing);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameOutcome.ongoing()';
}


}




/// @nodoc
@JsonSerializable()

class OutcomeWin extends GameOutcome {
  const OutcomeWin({required this.winner, required  List<List<Position>> lines,  String? $type}): _lines = lines,$type = $type ?? 'win',super._();
  factory OutcomeWin.fromJson(Map<String, dynamic> json) => _$OutcomeWinFromJson(json);

 final  Player winner;
 final  List<List<Position>> _lines;
 List<List<Position>> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of GameOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutcomeWinCopyWith<OutcomeWin> get copyWith => _$OutcomeWinCopyWithImpl<OutcomeWin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutcomeWinToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OutcomeWin&&(identical(other.winner, winner) || other.winner == winner)&&const DeepCollectionEquality().equals(other.lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,winner,const DeepCollectionEquality().hash(_lines));
}

@override
String toString() {
    return 'GameOutcome.win(winner: $winner, lines: $lines)';
}


}

/// @nodoc
abstract mixin class $OutcomeWinCopyWith<$Res> implements $GameOutcomeCopyWith<$Res> {
  factory $OutcomeWinCopyWith(OutcomeWin value, $Res Function(OutcomeWin) _then) = _$OutcomeWinCopyWithImpl;
@useResult
$Res call({
 Player winner, List<List<Position>> lines
});




}
/// @nodoc
class _$OutcomeWinCopyWithImpl<$Res>
    implements $OutcomeWinCopyWith<$Res> {
  _$OutcomeWinCopyWithImpl(this._self, this._then);

  final OutcomeWin _self;
  final $Res Function(OutcomeWin) _then;

/// Create a copy of GameOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? winner = null,Object? lines = null,}) {
  return _then(OutcomeWin(
winner: null == winner ? _self.winner : winner // ignore: cast_nullable_to_non_nullable
as Player,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<List<Position>>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class OutcomeDraw extends GameOutcome {
  const OutcomeDraw({required this.reason,  String? $type}): $type = $type ?? 'draw',super._();
  factory OutcomeDraw.fromJson(Map<String, dynamic> json) => _$OutcomeDrawFromJson(json);

 final  DrawReason reason;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of GameOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutcomeDrawCopyWith<OutcomeDraw> get copyWith => _$OutcomeDrawCopyWithImpl<OutcomeDraw>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutcomeDrawToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OutcomeDraw&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'GameOutcome.draw(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $OutcomeDrawCopyWith<$Res> implements $GameOutcomeCopyWith<$Res> {
  factory $OutcomeDrawCopyWith(OutcomeDraw value, $Res Function(OutcomeDraw) _then) = _$OutcomeDrawCopyWithImpl;
@useResult
$Res call({
 DrawReason reason
});




}
/// @nodoc
class _$OutcomeDrawCopyWithImpl<$Res>
    implements $OutcomeDrawCopyWith<$Res> {
  _$OutcomeDrawCopyWithImpl(this._self, this._then);

  final OutcomeDraw _self;
  final $Res Function(OutcomeDraw) _then;

/// Create a copy of GameOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(OutcomeDraw(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as DrawReason,
  ));
}


}

// dart format on
