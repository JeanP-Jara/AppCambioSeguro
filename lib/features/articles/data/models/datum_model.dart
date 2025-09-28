import 'package:app_cambioseguro/features/articles/domain/entities/datum_entity.dart';

class DatumModel extends DatumEntity {
  DatumModel({
    required super.typeChange,
    required super.title,
    required super.shortDescription,
    required super.status,
    required super.slug,
    required super.urlImage,
    required super.createdAt,
  });

  factory DatumModel.fromMap(Map<String, dynamic> map) {
    return DatumModel(
      typeChange: map['type_change'] ?? false,
      title: map['title'] ?? '',
      shortDescription: map['short_description'] ?? '',
      status: map['status'] ?? false,
      slug: map['slug'] ?? '',
      urlImage: map['url_image'] ?? '',
      createdAt: DateTime.parse(map['created_at'] ?? ''),
    );
  }
}