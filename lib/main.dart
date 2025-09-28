import 'package:app_cambioseguro/config/dependecies.dart';
import 'package:app_cambioseguro/config/pages.dart';
import 'package:app_cambioseguro/config/route.dart';
import 'package:app_cambioseguro/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_ES', null);
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cambio Seguro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Kcolors.kPrimaryColors,),
      ),
      initialRoute: Routes.cotizacion,
      routes: appRoutes(),
    );
  }
}