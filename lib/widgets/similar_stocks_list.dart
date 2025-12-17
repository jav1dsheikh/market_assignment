import 'package:flutter/material.dart';
import 'package:market_assignment/theme/app_colors.dart';

class SimilarStocksList extends StatelessWidget {
  const SimilarStocksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset('assets/images/similar.png', width: 22, height: 22),

                  const SizedBox(width: 8),
                  const Text(
                    "Similar To This",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Image.asset('assets/images/expand.png', width: 20, height: 20),
            ],
          ),
        ),
        
        Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: -15,
              top: 10,
              bottom: -10,
              right: 20,
              child: Transform.rotate(
                angle: -0.05,
                child: Container(
                  decoration: BoxDecoration(
                    gradient:  LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.grey200,
                        AppColors.grey200.withAlpha(100),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
              ),
            ),
            Positioned(
              right: -15,
              top: 10,
              bottom: -10,
              left: 180,
              child: Transform.rotate(
                angle: 0.05,
                child: Container(
                  decoration: BoxDecoration(
                    gradient:  LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.grey200,
                        AppColors.grey200.withAlpha(100),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [AppColors.cardShadow],
                border: Border.all(color: AppColors.border)
              ),
              child: Column(
                children: [
                  _StockItem(
                    name: "Apple Inc.",
                    mktCap: "\$3.1T",
                    price: "\$195.31",
                    change: "+\$2.34",
                    changePercent: "0.17%",
                  ),
                  const _FadedDivider(),
                  _StockItem(
                    name: "Apple Inc.",
                    mktCap: "\$3.1T",
                    price: "\$195.31",
                    change: "+\$2.34",
                    changePercent: "0.17%",
                  ),
                  const _FadedDivider(),
                  _StockItem(
                    name: "Apple Inc.",
                    mktCap: "\$3.1T",
                    price: "\$195.31",
                    change: "+\$2.34",
                    changePercent: "0.17%",
                    isLast: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FadedDivider extends StatelessWidget {
  const _FadedDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.border.withAlpha(0),
            AppColors.border,
            AppColors.border.withAlpha(0),
          ],
        ),
      ),
    );
  }
}

class _StockItem extends StatelessWidget {
  final String name;
  final String mktCap;
  final String price;
  final String change;
  final String changePercent;
  final bool isLast;

  const _StockItem({
    required this.name,
    required this.mktCap,
    required this.price,
    required this.change,
    required this.changePercent,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: "Mkt. Cap ",
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
                      ),
                      TextSpan(
                        text: mktCap,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "$change ",
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12,
                      ),
                    ),
                    TextSpan(
                      text: changePercent,
                      style: const TextStyle(
                        color: AppColors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
