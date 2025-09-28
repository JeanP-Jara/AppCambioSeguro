import 'package:app_cambioseguro/features/articles/data/models/banner_model.dart';
import 'package:app_cambioseguro/features/articles/data/models/datum_model.dart';
import 'package:app_cambioseguro/features/articles/domain/entities/article_entity.dart';

class ArticleModel extends ArticleEntity {
  const ArticleModel({
    required super.error,
    required super.status,
    required super.message,
    required super.banner,
    required super.data,
    required super.total,
    required super.rows,
    required super.from,
    required super.to,
    required super.pages,
    required super.pageSelected,
  });

  factory ArticleModel.fromMap(Map<String, dynamic> map) {
    return ArticleModel(
      error: map['error'] ?? false,
      status: map['status'] ?? 0,
      message: map['message'] ?? '',
      banner: BannerModel.fromMap(map['banner'] as Map<String, dynamic>),
      data: map['data'] != null ? List<DatumModel>.from(
        (map['data'] as List).map(
          (x) => DatumModel.fromMap(x as Map<String, dynamic>),
        ),
      ) : [],
      total: map['total'] ?? 0,
      rows: map['rows'] ?? 0,
      from: map['from'] ?? 0,
      to: map['to'] ?? 0,
      pages: map['pages'] ?? 0,
      pageSelected: map['pageSelected'] ?? 0,
    );
  }
}
