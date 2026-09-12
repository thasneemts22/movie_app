import '../../domain/entities/cast.dart';

class CastModel extends CastMember {
  const CastModel({
    required super.id,
    required super.name,
    required super.character,
    super.profilePath,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    return CastModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] as String? ?? 'Unknown Actor',
      character: json['character'] as String? ?? 'Unknown Role',
      profilePath: json['profile_path'] as String?,
    );
  }
}
