import 'package:flutter/material.dart';
import 'routers/router.dart';
import 'theme/bmw_theme.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';



Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BMW Bayileri',
      theme: BMWTheme.lightTheme,
      darkTheme: BMWTheme.darkTheme,
      routerConfig: router,
    );
  }
}
