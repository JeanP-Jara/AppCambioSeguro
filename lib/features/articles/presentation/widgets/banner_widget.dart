import 'package:app_cambioseguro/features/articles/domain/entities/article_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BannerWidget extends StatelessWidget {
  const BannerWidget({
    super.key,
    required this.article,
  });

  final ArticleEntity article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [            
          Text(
            article.banner.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          CachedNetworkImage(
            imageUrl: article.banner.urlImage,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                height: 200,
                width: double.infinity,
                color: Colors.white,
              ),
            ),
            errorWidget: (context, url, error) {
              return const Icon(
                Icons.error,
                color: Colors.grey,
              );
            },
          ),            
          const SizedBox(height: 8),
          Text(
            article.banner.shortDescription,
            style: const TextStyle(fontSize: 14),
          ),
          Divider()
        ],
      ),
    );
  }
}