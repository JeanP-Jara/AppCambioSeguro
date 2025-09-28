import 'package:app_cambioseguro/features/articles/presentation/pages/article_page.dart';
import 'package:app_cambioseguro/features/cotizador/presentation/pages/cotizador_page.dart';
import 'package:flutter/material.dart';
import 'package:app_cambioseguro/config/route.dart';

Map<String, Widget Function(BuildContext)> appRoutes() {
  return{
    Routes.cotizacion:(_) => const CotizadorView(),
    Routes.article:(_) => const ArticleView(),
  };
}