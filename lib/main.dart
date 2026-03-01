import 'package:flutter/material.dart';
import 'package:aplikasi_katalog/core/routes/app_router.dart';
import 'package:aplikasi_katalog/injection.dart';

void main() {
  runApp(
    buildApp()
  );
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRouter.catalog,
      routes: AppRouter.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}