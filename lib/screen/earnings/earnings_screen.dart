import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  static const List<Map<String, dynamic>> _transactions = [
    {
      'id': 'TXN-8821',
      'orderId': '#ORD-1020',
      'buyer': 'Ramesh Kumar',
      'amount': 640.0,
      'date': '06 Apr 2026',
      'status': 'Credited',
    },
    {
      'id': 'TXN-8820',
      'orderId': '#ORD-1019',
      'buyer': 'Anita Mehta',
      'amount': 155.0,
      'date': '05 Apr 2026',
      'status': 'Credited',
    },
    {
      'id': 'TXN-8819',
      'orderId': '#ORD-1018',
      'buyer': 'Sanjay Tiwari',
      'amount': 425.0,
      'date': '05 Apr 2026',
      'status': 'Credited',
    },
    {
      'id': 'TXN-8818',
      'orderId': '#ORD-1017',
      'buyer': 'Lakshmi Rao',
      'amount': 240.0,
      'date': '04 Apr 2026',
      'status': 'Credited',
    },
    {
      'id': 'TXN-8815',
      'orderId': 'PAYOUT',
      'buyer': 'Bank Transfer',
      'amount': 5000.0,
      'date': '01 Apr 2026',
      'status': 'Withdrawn',
    },
    {
      'id': 'TXN-8810',
      'orderId': '#ORD-1015',
      'buyer': 'Divya Nair',
      'amount': 165.0,
      'date': '03 Apr 2026',
      'status': 'Credited',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Earnings & Payouts',
            style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Balance Card ─────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Available Balance',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.8), fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '₹2,615',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        height: 1),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _BalanceStat(label: 'This Month', value: '₹32,400'),
                      const SizedBox(width: 24),
                      _BalanceStat(label: 'Total Earned', value: '₹1,27,500'),
                      const SizedBox(width: 24),
                      _BalanceStat(label: 'Pending', value: '₹915'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                const Text('Withdrawal request submitted!'),
                            backgroundColor: AppColors.success,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Withdraw to Bank',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ─── Monthly Summary ──────────────────────────────────
            const Text('Monthly Summary',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Row(
              children: [
                _MonthCard(
                    month: 'Feb', amount: '₹27k', change: '+38%', isUp: true),
                const SizedBox(width: 8),
                _MonthCard(
                    month: 'Mar', amount: '₹31k', change: '+15%', isUp: true),
                const SizedBox(width: 8),
                _MonthCard(
                    month: 'Apr',
                    amount: '₹32.4k',
                    change: '+5%',
                    isUp: true,
                    isCurrent: true),
              ],
            ),

            const SizedBox(height: 20),

            // ─── Transaction History ──────────────────────────────
            const Text('Transaction History',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 12),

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
                children: _transactions.asMap().entries.map((entry) {
                  final i = entry.key;
                  final t = entry.value;
                  final isCredited = t['status'] == 'Credited';
                  final isLast = i == _transactions.length - 1;

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: isCredited
                                    ? AppColors.success.withOpacity(0.1)
                                    : AppColors.error.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isCredited
                                    ? Icons.arrow_downward_rounded
                                    : Icons.arrow_upward_rounded,
                                color: isCredited
                                    ? AppColors.success
                                    : AppColors.error,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(t['buyer'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                          color: AppColors.textPrimary)),
                                  const SizedBox(height: 2),
                                  Text(
                                      '${t['orderId']}  ·  ${t['date']}',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: AppColors.textHint)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${isCredited ? '+' : '-'}₹${t['amount'].toInt()}',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      color: isCredited
                                          ? AppColors.success
                                          : AppColors.error),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: isCredited
                                        ? AppColors.success.withOpacity(0.1)
                                        : AppColors.error.withOpacity(0.1),
                                    borderRadius:
                                        BorderRadius.circular(6),
                                  ),
                                  child: Text(t['status'],
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: isCredited
                                              ? AppColors.success
                                              : AppColors.error)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (!isLast)
                        const Divider(
                            color: AppColors.divider,
                            height: 1,
                            indent: 16,
                            endIndent: 16),
                    ],
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            // ─── Bank Details ─────────────────────────────────────
            Container(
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
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.account_balance_outlined,
                        color: AppColors.primaryLight, size: 22),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bank Account',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary)),
                        SizedBox(height: 3),
                        Text('SBI  ·  ****  ****  4782',
                            style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                        foregroundColor: AppColors.primaryLight),
                    child: const Text('Change',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BalanceStat extends StatelessWidget {
  final String label;
  final String value;
  const _BalanceStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: Colors.white.withOpacity(0.7), fontSize: 10)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14)),
      ],
    );
  }
}

class _MonthCard extends StatelessWidget {
  final String month;
  final String amount;
  final String change;
  final bool isUp;
  final bool isCurrent;

  const _MonthCard({
    required this.month,
    required this.amount,
    required this.change,
    required this.isUp,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isCurrent ? AppColors.primarySurface : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isCurrent
                ? AppColors.primaryLight.withOpacity(0.4)
                : AppColors.divider,
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(month,
                style: TextStyle(
                    fontSize: 12,
                    color: isCurrent
                        ? AppColors.primaryLight
                        : AppColors.textSecondary,
                    fontWeight: isCurrent
                        ? FontWeight.w700
                        : FontWeight.w400)),
            const SizedBox(height: 6),
            Text(amount,
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: isCurrent
                        ? AppColors.primary
                        : AppColors.textPrimary)),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(change,
                  style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.success)),
            ),
          ],
        ),
      ),
    );
  }
}
