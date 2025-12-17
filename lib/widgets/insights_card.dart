import 'package:flutter/material.dart';
import 'package:market_assignment/theme/app_colors.dart';

class InsightsCard extends StatelessWidget {
  const InsightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset('assets/images/insigts.png', width: 22, height: 22),
                  const SizedBox(width: 8),
                  const Text(
                    "Insights",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Image.asset('assets/images/expand.png', width: 22, height: 22),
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
                border: Border.all(color: AppColors.border),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Annual Returns",
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ShaderMask(
                            shaderCallback:
                                (bounds) => const LinearGradient(
                                  colors: [
                                    AppColors.black,
                                    AppColors.green,
                                    AppColors.greenGraphMedium,
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ).createShader(bounds),
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "9.20",
                                    style: TextStyle(
                                      fontFamily: 'Obviously Variable',
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  WidgetSpan(
                                    alignment:
                                        PlaceholderAlignment.aboveBaseline,
                                    baseline: TextBaseline.alphabetic,
                                    child: Text(
                                      "%",
                                      style: TextStyle(
                                        fontFamily: 'Obviously Variable',
                                        fontSize: 16,
                                        height: 1.8,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          const Text(
                            "Avg. Vol. ",
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                          const Text(
                            "62.06M",
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (var h in [
                          0.6,
                          0.5,
                          0.3,
                          0.5,
                          0.4,
                          0.7,
                          0.5,
                          0.4,
                          0.3,
                          0.2,
                          0.9,
                          0.8,
                          0.7,
                          0.6,
                          0.5,
                          0.7,
                          0.8,
                          0.6,
                        ])
                          Container(
                            width: 4,
                            height: 60 * h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.greenGraphMedium,
                                  AppColors.greenGraphDark.withAlpha(153),
                                  AppColors.greenLight.withAlpha(0),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _BottomStat(label: "Market Cap", value: "\$3.1T"),
                      _BottomStat(label: "P/E Ratio", value: "26.4"),
                      _BottomStat(label: "Div. Yield", value: "0.52%"),
                    ],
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

class _BottomStat extends StatelessWidget {
  final String label;
  final String value;

  const _BottomStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
