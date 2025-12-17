import 'package:flutter/material.dart';
import 'package:market_assignment/theme/app_colors.dart';

class AutoInvestBanner extends StatelessWidget {
  const AutoInvestBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.deepPurple,
            AppColors.deepPurple.withAlpha(20),
          ],
        ),
      ),
      padding: const EdgeInsets.all(1.5),
      child: Container(
        decoration: BoxDecoration(
          gradient: const RadialGradient(
            center: Alignment.bottomLeft,
            radius: 2.5,
            colors: [
              AppColors.bannerGradient1,
              AppColors.bannerGradient2,
              AppColors.bannerGradient3,
            ],
          ),
          borderRadius: BorderRadius.circular(22.5),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              bottom: 75,
              right: 10,
              child: Image.asset('assets/images/arrow.png', width: 100),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: double.infinity),
                  const Text(
                    "Auto-Invest on\nyour schedule",
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: 'Obviously Variable',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1,
                      letterSpacing: -1
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: 200,
                    child: Text(
                      "Investing consistently helps average out costs over time.",
                      style: TextStyle(
                        fontFamily: 'Obviously Variable',
                        color: AppColors.white,
                        fontSize: 12,
                        letterSpacing: -1
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 34,
              bottom: 24,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child:  Icon(
                  Icons.arrow_forward,
                  color: AppColors.deepPurple.withAlpha(160),
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
