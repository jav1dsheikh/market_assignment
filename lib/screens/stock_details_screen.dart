import 'package:flutter/material.dart';
import 'package:market_assignment/theme/app_colors.dart';
import 'package:market_assignment/widgets/auto_invest_banner.dart';
import 'package:market_assignment/widgets/insights_card.dart';
import 'package:market_assignment/widgets/main_stock_card.dart';
import 'package:market_assignment/widgets/similar_stocks_list.dart';

class StockDetailsScreen extends StatefulWidget {
  const StockDetailsScreen({super.key});

  @override
  State<StockDetailsScreen> createState() => _StockDetailsScreenState();
}

class _StockDetailsScreenState extends State<StockDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: AppColors.transparent,
          elevation: 0,
        ),
      ),
      child: Scaffold(
        backgroundColor: AppColors.cardBackground,
        appBar: AppBar(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        leadingWidth: 84,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.black),
            onPressed: () {},
          ),
        ),
        title: Column(
          children: [
            const Text(
              "Markets Open",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
            ),
            const SizedBox(height: 16),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                Image.asset(
                  'assets/images/sun_arc.png',
                  width: 107,
                  fit: BoxFit.contain,
                ),
                Positioned(
                  bottom: -2,
                  left: 22,
                  child: Image.asset(
                    'assets/images/green_sun.png',
                    height: 18,
                    width: 18,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.grey50, AppColors.grey100],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withAlpha(13),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Image.asset('assets/images/favourite.png', width: 14, height: 20),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 36),
        child: Column(
          children: [
            const SizedBox(height: 12),
            const MainStockCard(),
            const SizedBox(height: 24),
            const InsightsCard(),
            const SizedBox(height: 36),
            const AutoInvestBanner(),
            const SimilarStocksList(),
            const SizedBox(height: 150),
          ],
        ),
      ),
      bottomSheet: Container(
        margin: const EdgeInsets.only(bottom: 20,left: 32,right: 32),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.border,width: 2),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Image.asset('assets/images/apple.png', width: 40,height: 40),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "\$195.31",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "+1.46% today",
                  style: TextStyle(
                    color: AppColors.green,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonBackground,
                foregroundColor: AppColors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: AppColors.border)
                  
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text(
                "Invest",
                style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: AppColors.greenDark),
                
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
