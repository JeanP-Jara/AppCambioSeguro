import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ArticlePlaceholderWidget extends StatelessWidget {
  const ArticlePlaceholderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 12,
                      width: 80,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 8),
                    ),

                    // title
                    Container(
                      height: 16,
                      width: double.infinity,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 8),
                    ),
                    Container(
                      height: 16,
                      width: 150,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 12),
                    ),

                    // img
                    Container(
                      height: 180,
                      width: double.infinity,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 12),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        height: 12,
                        width: 100,
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 8),
                      ),
                    ),
                    Container(
                      height: 14,
                      width: double.infinity,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 6),
                    ),
                    Container(
                      height: 14,
                      width: double.infinity,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 6),
                    ),
                    Container(height: 14, width: 200, color: Colors.white),
                  ],
                ),
              ),
            ),
            childCount: 5,
          ),
        ),
      ],
    );
  }
}
