import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class SellerProfileScreen extends StatelessWidget {
  const SellerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.heroBanner),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white.withOpacity(0.3), width: 2),
                        ),
                        child: const Icon(Icons.person_rounded,
                            size: 44, color: Colors.white),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Ravi Kumar',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Ravi\'s Organic Farm · Bengaluru',
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            title: const Text('Profile',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w700)),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ─── Stats ──────────────────────────────────
                  Row(
                    children: [
                      _ProfileStat(label: 'Products', value: '8'),
                      _ProfileStat(label: 'Orders', value: '218'),
                      _ProfileStat(label: 'Rating', value: '4.7'),
                      _ProfileStat(label: 'Reviews', value: '94'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ─── Seller Info ─────────────────────────────
                  _SectionCard(
                    title: 'Farm Details',
                    children: [
                      _InfoRow(icon: Icons.storefront_outlined, label: 'Farm Name', value: "Ravi's Organic Farm"),
                      _InfoRow(icon: Icons.location_on_outlined, label: 'Location', value: 'Bengaluru, Karnataka'),
                      _InfoRow(icon: Icons.eco_rounded, label: 'Speciality', value: 'Vegetables & Dairy'),
                      _InfoRow(icon: Icons.calendar_today_outlined, label: 'Member Since', value: 'January 2024'),
                    ],
                  ),
                  const SizedBox(height: 12),

                  _SectionCard(
                    title: 'Account',
                    children: [
                      _InfoRow(icon: Icons.person_outline_rounded, label: 'Full Name', value: 'Ravi Kumar'),
                      _InfoRow(icon: Icons.mail_outline_rounded, label: 'Email', value: 'ravi@farmora.com'),
                      _InfoRow(icon: Icons.phone_outlined, label: 'Phone', value: '+91 98765 43210'),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // ─── Menu Items ──────────────────────────────
                  _SectionCard(
                    title: 'Settings',
                    children: [
                      _MenuRow(icon: Icons.account_balance_wallet_outlined, label: 'Earnings & Payouts', onTap: () {
                        Navigator.pushNamed(context, '/earnings');
                      }),
                      _MenuRow(icon: Icons.notifications_outlined, label: 'Notifications', onTap: () {
                        Navigator.pushNamed(context, '/notifications');
                      }),
                      _MenuRow(icon: Icons.payment_outlined, label: 'Payment Details', onTap: () {}),
                      _MenuRow(icon: Icons.help_outline_rounded, label: 'Help & Support', onTap: () {}),
                      _MenuRow(icon: Icons.privacy_tip_outlined, label: 'Privacy Policy', onTap: () {}),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // ─── Logout ──────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                      icon: const Icon(Icons.logout_rounded,
                          color: AppColors.error, size: 18),
                      label: const Text('Sign Out',
                          style: TextStyle(
                              color: AppColors.error,
                              fontWeight: FontWeight.w600,
                              fontSize: 15)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.error),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    'Farmora Seller v1.0.0\nPart of the Farmora Project',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textHint, height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String label;
  final String value;
  const _ProfileStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2))
          ],
        ),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                    color: AppColors.primary)),
            const SizedBox(height: 3),
            Text(label,
                style: const TextStyle(
                    fontSize: 10, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SectionCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Text(title,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                    letterSpacing: 0.3)),
          ),
          const Divider(color: AppColors.divider, height: 1),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryLight, size: 18),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textHint)),
              const SizedBox(height: 1),
              Text(value,
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary)),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuRow({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryLight, size: 18),
            const SizedBox(width: 12),
            Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary))),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textHint, size: 18),
          ],
        ),
      ),
    );
  }
}
