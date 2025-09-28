import 'package:app_cambioseguro/features/articles/domain/entities/banner_entity.dart';

class BannerModel extends BannerEntity {
  BannerModel({
    required super.title,
    required super.shortDescription,
    required super.slug,
    required super.urlImage,
    required super.createdAt,
    required super.v,
  });

  factory BannerModel.fromMap(Map<String, dynamic> map) {
    return BannerModel(
      title: map['title'] ?? '',
      shortDescription: map['short_description'] ?? '',
      slug: map['slug'] ?? '',
      urlImage: map['url_image'] ?? '',
      createdAt: DateTime.parse(map['created_at'] ?? ''),
      v: map['__v'] ?? 0,
    );
  }
}
