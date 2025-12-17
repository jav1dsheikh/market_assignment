import 'package:flutter/material.dart';
import 'package:market_assignment/screens/stock_details_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_assignment/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Market Assignment',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.cardBackground,
        textTheme: GoogleFonts.dmSansTextTheme(),
      ),
      home: const StockDetailsScreen(),
    );
  }
}
