import 'package:meta/meta.dart';

import 'player.dart';

/// A marble on the board.
///
/// [id] is stable for the marble's whole life, so the UI can track a marble
/// while the rings rotate and animate it sliding to its new cell.
@immutable
final class Marble {
  const Marble({required this.id, required this.owner});

  factory Marble.fromJson(Map<String, dynamic> json) => Marble(
    id: json['id'] as int,
    owner: Player.values.byName(json['owner'] as String),
  );

  final int id;
  final Player owner;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'owner': owner.name,
  };

  @override
  bool operator ==(Object other) =>
      other is Marble && other.id == id && other.owner == owner;

  @override
  int get hashCode => Object.hash(id, owner);

  @override
  String toString() => 'Marble(#$id, ${owner.name})';
}
