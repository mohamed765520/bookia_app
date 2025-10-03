import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/services/dio_provider.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/app_font.dart';
import 'package:flutter/material.dart';

void main() {
  DioProvider.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: Routes.routes,
      theme: ThemeData(
        fontFamily: AppFont.dMSerifDisplayFamily,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.fillColorBorder,
          // border: OutlineInputBorder(
          //   borderSide: BorderSide(color: AppColors.borderSide),
          //   borderRadius: BorderRadius.circular(8),
          // ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.borderSide),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.borderSide),
            borderRadius: BorderRadius.circular(8),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.errorBorder),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.errorBorder),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
