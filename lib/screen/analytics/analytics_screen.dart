import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../models/data.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Analytics',
            style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Summary Cards ──────────────────────────────────
            Row(
              children: [
                _SummaryCard(
                  label: 'Total Revenue',
                  value: '₹1,27,500',
                  change: '+18%',
                  isUp: true,
                  icon: Icons.trending_up_rounded,
                  color: AppColors.success,
                ),
                const SizedBox(width: 10),
                _SummaryCard(
                  label: 'Total Orders',
                  value: '218',
                  change: '+24',
                  isUp: true,
                  icon: Icons.shopping_bag_outlined,
                  color: AppColors.info,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _SummaryCard(
                  label: 'Avg Order Value',
                  value: '₹485',
                  change: '-3%',
                  isUp: false,
                  icon: Icons.receipt_outlined,
                  color: AppColors.warning,
                ),
                const SizedBox(width: 10),
                _SummaryCard(
                  label: 'Repeat Buyers',
                  value: '61%',
                  change: '+5%',
                  isUp: true,
                  icon: Icons.people_outline_rounded,
                  color: AppColors.primary,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ─── Revenue Chart ──────────────────────────────────
            _ChartCard(
              title: 'Monthly Revenue (₹ 000s)',
              child: _BarChart(
                labels: ['Nov', 'Dec', 'Jan', 'Feb', 'Mar', 'Apr'],
                values: [18, 22, 19, 27, 31, 32],
                maxValue: 35,
              ),
            ),

            const SizedBox(height: 14),

            // ─── Category Breakdown ─────────────────────────────
            _ChartCard(
              title: 'Sales by Category',
              child: Column(
                children: [
                  _CategoryBar(label: 'Dairy', value: 0.38, color: AppColors.info),
                  const SizedBox(height: 8),
                  _CategoryBar(label: 'Fruits', value: 0.25, color: AppColors.secondary),
                  const SizedBox(height: 8),
                  _CategoryBar(label: 'Grains', value: 0.17, color: AppColors.success),
                  const SizedBox(height: 8),
                  _CategoryBar(label: 'Vegetables', value: 0.14, color: AppColors.primaryLight),
                  const SizedBox(height: 8),
                  _CategoryBar(label: 'Herbs', value: 0.06, color: AppColors.textSecondary),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ─── Product Performance ────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Text(
                      'Product Performance',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: AppColors.divider, height: 1),
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                    child: Row(
                      children: const [
                        Expanded(
                            flex: 3,
                            child: Text('Product',
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textHint))),
                        Expanded(
                            child: Text('Sold',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textHint))),
                        Expanded(
                            flex: 2,
                            child: Text('Revenue',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textHint))),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.divider, height: 1),
                  ...MockData.products.map((p) => Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.network(
                                          p.imageUrl,
                                          width: 32,
                                          height: 32,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) =>
                                              Container(
                                            width: 32,
                                            height: 32,
                                            color: AppColors.primarySurface,
                                            child: const Icon(Icons.eco_rounded,
                                                size: 16,
                                                color: AppColors.primaryLight),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(p.name,
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                    color:
                                                        AppColors.textPrimary),
                                                maxLines: 1,
                                                overflow:
                                                    TextOverflow.ellipsis),
                                            Row(
                                              children: [
                                                const Icon(
                                                    Icons.star_rounded,
                                                    color: AppColors.secondary,
                                                    size: 11),
                                                const SizedBox(width: 2),
                                                Text('${p.rating}',
                                                    style: const TextStyle(
                                                        fontSize: 10,
                                                        color: AppColors
                                                            .textSecondary)),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Text('${p.totalSold}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary)),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    '₹${(p.revenue / 1000).toStringAsFixed(1)}k',
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.primaryLight),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(
                              color: AppColors.divider,
                              height: 1,
                              indent: 16,
                              endIndent: 16),
                        ],
                      )),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Summary Card ─────────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final String change;
  final bool isUp;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.change,
    required this.isUp,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: isUp
                        ? AppColors.success.withOpacity(0.1)
                        : AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    change,
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isUp ? AppColors.success : AppColors.error),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                  color: AppColors.textPrimary),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Chart Card ───────────────────────────────────────────────────────────────

class _ChartCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _ChartCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

// ─── Bar Chart ─────────────────────────────────────────────────────────────────

class _BarChart extends StatelessWidget {
  final List<String> labels;
  final List<int> values;
  final int maxValue;

  const _BarChart({
    required this.labels,
    required this.values,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(labels.length, (i) {
          final heightFraction = values[i] / maxValue;
          final isMax = values[i] == values.reduce((a, b) => a > b ? a : b);

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${values[i]}',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isMax
                            ? AppColors.primary
                            : AppColors.textSecondary),
                  ),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    height: 100 * heightFraction,
                    decoration: BoxDecoration(
                      color: isMax
                          ? AppColors.primary
                          : AppColors.primarySurface,
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(labels[i],
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.textSecondary)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── Category Bar ─────────────────────────────────────────────────────────────

class _CategoryBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _CategoryBar(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
            width: 80,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: AppColors.grey200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(value * 100).toInt()}%',
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
