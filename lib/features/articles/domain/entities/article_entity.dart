// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:app_cambioseguro/features/articles/domain/entities/banner_entity.dart';
import 'package:app_cambioseguro/features/articles/domain/entities/datum_entity.dart';

class ArticleEntity {
    final bool error;
    final int status;
    final String message;
    final BannerEntity banner;
    final List<DatumEntity> data;
    final int total;
    final int rows;
    final int from;
    final int to;
    final int pages;
    final int pageSelected;

    const ArticleEntity({
        required this.error,
        required this.status,
        required this.message,
        required this.banner,
        required this.data,
        required this.total,
        required this.rows,
        required this.from,
        required this.to,
        required this.pages,
        required this.pageSelected,
    });


  ArticleEntity copyWith({
    bool? error,
    int? status,
    String? message,
    BannerEntity? banner,
    List<DatumEntity>? data,
    int? total,
    int? rows,
    int? from,
    int? to,
    int? pages,
    int? pageSelected,
  }) {
    return ArticleEntity(
      error: error ?? this.error,
      status: status ?? this.status,
      message: message ?? this.message,
      banner: banner ?? this.banner,
      data: data ?? this.data,
      total: total ?? this.total,
      rows: rows ?? this.rows,
      from: from ?? this.from,
      to: to ?? this.to,
      pages: pages ?? this.pages,
      pageSelected: pageSelected ?? this.pageSelected,
    );
  }
}
