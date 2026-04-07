import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_Notif> _notifications = [
    _Notif(
      icon: Icons.shopping_bag_rounded,
      color: AppColors.success,
      title: 'New order received',
      body: 'Priya Sharma placed an order for A2 Cow Milk × 5 litres.',
      time: '2 min ago',
      isRead: false,
    ),
    _Notif(
      icon: Icons.star_rounded,
      color: AppColors.secondary,
      title: 'New review on Alphonso Mangoes',
      body: 'Ramesh Kumar gave you 5 stars: "Best mangoes this season!"',
      time: '1 hr ago',
      isRead: false,
    ),
    _Notif(
      icon: Icons.warning_amber_rounded,
      color: AppColors.warning,
      title: 'Low stock alert',
      body: 'Basmati Rice is running low — only 8 kg remaining.',
      time: '3 hrs ago',
      isRead: false,
    ),
    _Notif(
      icon: Icons.currency_rupee_rounded,
      color: AppColors.primary,
      title: 'Payment received',
      body: '₹640 credited for Order #ORD-1020 (Alphonso Mangoes).',
      time: 'Yesterday',
      isRead: true,
    ),
    _Notif(
      icon: Icons.local_shipping_outlined,
      color: AppColors.info,
      title: 'Order #ORD-1019 delivered',
      body: 'Anita Mehta\'s order has been marked as delivered.',
      time: 'Yesterday',
      isRead: true,
    ),
    _Notif(
      icon: Icons.campaign_outlined,
      color: AppColors.primaryLight,
      title: 'Farmora tip',
      body: 'Adding harvest dates to your listings increases buyer trust by 40%.',
      time: '2 days ago',
      isRead: true,
    ),
  ];

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final unread = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Notifications',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Colors.white)),
            if (unread > 0)
              Text('$unread unread',
                  style: TextStyle(
                      fontSize: 12, color: Colors.white.withOpacity(0.8))),
          ],
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          if (unread > 0)
            TextButton(
              onPressed: _markAllRead,
              style:
                  TextButton.styleFrom(foregroundColor: Colors.white),
              child: const Text('Mark all read',
                  style: TextStyle(fontSize: 12)),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined,
                      size: 72, color: AppColors.grey400),
                  SizedBox(height: 16),
                  Text('No notifications',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary)),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final n = _notifications[index];
                return GestureDetector(
                  onTap: () {
                    setState(() => n.isRead = true);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: n.isRead
                          ? AppColors.surface
                          : AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: n.isRead
                            ? AppColors.divider
                            : AppColors.primaryLight.withOpacity(0.3),
                      ),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2)),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: n.color.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(n.icon, color: n.color, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(n.title,
                                        style: TextStyle(
                                            fontWeight: n.isRead
                                                ? FontWeight.w600
                                                : FontWeight.w700,
                                            fontSize: 13,
                                            color: AppColors.textPrimary)),
                                  ),
                                  if (!n.isRead)
                                    Container(
                                      width: 8,
                                      height: 8,
                                      margin:
                                          const EdgeInsets.only(left: 6),
                                      decoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(n.body,
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                      height: 1.4)),
                              const SizedBox(height: 6),
                              Text(n.time,
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.textHint)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _Notif {
  final IconData icon;
  final Color color;
  final String title;
  final String body;
  final String time;
  bool isRead;

  _Notif({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
    required this.time,
    required this.isRead,
  });
}
