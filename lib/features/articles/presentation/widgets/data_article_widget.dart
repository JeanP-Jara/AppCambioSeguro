import 'package:app_cambioseguro/features/articles/domain/entities/datum_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class DataArticleWidget extends StatelessWidget {
  const DataArticleWidget({
    super.key,
    required this.data,
  });

  final DatumEntity data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                DateFormat("d 'de' MMMM 'del' y", 'es_ES').format(data.createdAt),
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          CachedNetworkImage(
            imageUrl: data.urlImage,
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
            data.shortDescription,
            style: const TextStyle(fontSize: 14),
          ),    
          Divider()        
        ],
      ),
    );
  }
}