import 'package:flutter/material.dart';
import 'package:imc/home_page.dart';
import 'package:imc/pages/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter State Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primaryBlue,
        secondaryHeaderColor:
            AppColors.secondaryCustom,
        primaryColorLight: AppColors.purpleCustom,
        primaryColorDark: AppColors.pinkCustom,
        buttonTheme: ButtonThemeData(
          buttonColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              12,
            ),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}
