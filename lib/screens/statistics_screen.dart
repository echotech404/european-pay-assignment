import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/transaction.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../routes/app_routes.dart';

/// Balance overview: current balance, a simple line chart across
/// months, and a short preview of recent transactions.
class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  // Index of the highlighted month tab (Jan, matching the design).
  int _selectedMonth = 3;

  void _goToTab(BuildContext context, int index) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    if (index != 0) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.homeDashboard, arguments: index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Expanded(
                    child: Text(
                      'Statistics',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    const Text('Current Balance',
                        style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                    const SizedBox(height: 4),
                    const Text('€8,545.00',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 140,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _LineChartPainter(
                          values: MockData.monthlyBalances,
                          lineColor: AppColors.primaryNavy,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(MockData.monthLabels.length, (index) {
                        final bool isSelected = index == _selectedMonth;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedMonth = index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primaryNavy : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              MockData.monthLabels[index],
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isSelected ? Colors.white : AppColors.textSecondary,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Transaction',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pushNamed(AppRoutes.transactionHistory),
                          child: const Text('See all',
                              style: TextStyle(fontSize: 13, color: AppColors.primaryNavy, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...MockData.todayTransactions.take(3).map((t) => TransactionTile(transaction: t)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            CustomBottomNavBar(currentIndex: 2, onTap: (i) => _goToTab(context, i)),
          ],
        ),
      ),
    );
  }
}

/// A lightweight hand-rolled line chart, avoiding a heavier charting
/// dependency for this simple use case. Draws a smooth-ish line through
/// [values], scaled to fit the available width/height.
class _LineChartPainter extends CustomPainter {
  final List<double> values;
  final Color lineColor;

  _LineChartPainter({required this.values, required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final double minVal = values.reduce((a, b) => a < b ? a : b);
    final double maxVal = values.reduce((a, b) => a > b ? a : b);
    final double range = (maxVal - minVal) == 0 ? 1 : (maxVal - minVal);

    final double stepX = size.width / (values.length - 1);

    final List<Offset> points = List.generate(values.length, (i) {
      final double normalized = (values[i] - minVal) / range;
      final double y = size.height - (normalized * size.height);
      return Offset(i * stepX, y);
    });

    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final midX = (prev.dx + curr.dx) / 2;
      // Simple quadratic smoothing between points.
      path.quadraticBezierTo(midX, prev.dy, midX, (prev.dy + curr.dy) / 2);
      path.quadraticBezierTo(midX, curr.dy, curr.dx, curr.dy);
    }
    canvas.drawPath(path, linePaint);

    // Small dot on the last (most recent) point.
    canvas.drawCircle(points.last, 4, Paint()..color = lineColor);
    canvas.drawCircle(points.last, 7, Paint()..color = lineColor.withOpacity(0.2));
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.lineColor != lineColor;
  }
}
