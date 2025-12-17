import 'package:flutter/material.dart';
import 'package:market_assignment/theme/app_colors.dart';

class MainStockCard extends StatelessWidget {
  const MainStockCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 26),
          width: double.infinity,
          height: 368,
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: AppColors.greenGraphMedium.withAlpha(128),
                blurRadius: 20,
              ),
              AppColors.cardShadow,
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 8),
              const Text(
                "Apple Inc.",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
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
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text(
                        '\$',
                        style: TextStyle(
                          fontFamily: 'Obviously Variable',
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const Text(
                      '195.31',
                      style: TextStyle(
                        fontFamily: 'Obviously Variable',
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(1.5),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.black26, AppColors.black12],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.greenLight,
                    borderRadius: BorderRadius.circular(10.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/up_double_arrow.png',
                        width: 22,
                        height: 22,
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        "\$2.34 today",
                        style: TextStyle(
                          color: AppColors.green,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: StockChartPainter(),
                ),
              ),
              const SizedBox(height: 24),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _TimeFrameItem(text: "1D", isSelected: true),
                  _TimeFrameItem(text: "1M"),
                  _TimeFrameItem(text: "1Y"),
                  _TimeFrameItem(text: "3Y"),
                  _TimeFrameItem(text: "5Y"),
                  _TimeFrameItem(text: "All"),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          child: Image.asset('assets/images/apple.png', width: 52, height: 52),
        ),
      ],
    );
  }
}

class _TimeFrameItem extends StatelessWidget {
  final String text;
  final bool isSelected;

  const _TimeFrameItem({required this.text, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            width: 20,
            height: 2,
            color: AppColors.black,
          ),
        Text(
          text,
          style: TextStyle(
            color: isSelected ? AppColors.black : AppColors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

class StockChartPainter extends StatelessWidget {
  const StockChartPainter({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: ChartPainter());
  }
}

class ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint =
        Paint()
          ..color = AppColors.grey.withAlpha(51)
          ..style = PaintingStyle.fill;

    for (double i = 0; i < size.width; i += 15) {
      for (double j = 0; j < size.height; j += 15) {
        canvas.drawCircle(Offset(i, j), 1.5, gridPaint);
      }
    }

    double dashWidth = 6;
    double dashSpace = 6;
    double startY = -32;
    double endY = size.height;
    double x = size.width * 0.5;

    final dottedPaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.green.withAlpha(180),
              AppColors.green.withAlpha(0),
            ],
          ).createShader(Rect.fromLTWH(x, startY, dashWidth, endY - startY));

    double currentY = startY;
    while (currentY < endY) {
      canvas.drawLine(
        Offset(x, currentY),
        Offset(x, currentY + dashWidth),
        dottedPaint,
      );
      currentY += dashWidth + dashSpace;
    }

    final paint =
        Paint()
          ..color = AppColors.green
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round;

    final path = Path();
    final h = size.height;
    final w = size.width;

    path.moveTo(0, h * 0.85);

    path.cubicTo(w * 0.04, h * 0.85, w * 0.04, h * 0.55, w * 0.08, h * 0.55);
    path.cubicTo(w * 0.12, h * 0.55, w * 0.12, h * 0.85, w * 0.16, h * 0.85);
    path.cubicTo(w * 0.20, h * 0.85, w * 0.20, h * 0.35, w * 0.24, h * 0.35);
    path.cubicTo(w * 0.28, h * 0.35, w * 0.28, h * 0.75, w * 0.32, h * 0.75);
    path.cubicTo(w * 0.36, h * 0.75, w * 0.36, h * 0.55, w * 0.40, h * 0.55);
    path.cubicTo(w * 0.44, h * 0.55, w * 0.46, h * 0.40, w * 0.50, h * 0.40);

    final fillPath = Path.from(path);
    fillPath.lineTo(w * 0.5, h);
    fillPath.lineTo(0, h);
    fillPath.close();

    final fillPaint =
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.green.withAlpha(51),
              AppColors.green.withAlpha(0),
            ],
          ).createShader(Rect.fromLTWH(0, 0, w, h));

    fillPaint.style = PaintingStyle.fill;
    canvas.drawPath(fillPath, fillPaint);

    canvas.drawPath(path, paint);

    final highlightCenter = Offset(w * 0.5, h * 0.40);

    canvas.drawCircle(
      highlightCenter,
      18,
      Paint()
        ..color = AppColors.green.withAlpha(26)
        ..style = PaintingStyle.fill,
    );

    canvas.drawCircle(
      highlightCenter,
      12,
      Paint()
        ..color = AppColors.green.withAlpha(46)
        ..style = PaintingStyle.fill,
    );

    canvas.drawCircle(
      highlightCenter,
      6,
      Paint()
        ..color = AppColors.green
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
