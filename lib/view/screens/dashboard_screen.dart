import 'package:flutter/material.dart';
import '../../utils/custom_snackbar.dart';
import 'modules/hukamnama_screen.dart';
import 'modules/calendar_screen.dart';
import 'modules/events_screen.dart';
import 'modules/donations_screen.dart';
import 'modules/announcements_screen.dart';
import 'modules/live_telecast_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String adminRole;

  const DashboardScreen({
    super.key,
    this.adminRole = 'Super Admin',
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final bool _isLiveTelecastActive = true;

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);
    const goldAccent = Color(0xFFFFB200);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE0F2FE),
              Color(0xFFFFF9F5),
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Top Header Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 14,
                    bottom: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome, Admin',
                                  style: TextStyle(
                                    color: primaryNavy,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Sri Akali Singh Gurdwara • ${widget.adminRole}',
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.notifications_active_outlined,
                              color: primaryNavy,
                              size: 24,
                            ),
                            onPressed: () {
                              showTopSnackBar(
                                context,
                                'No new admin notifications at this time',
                                type: SnackBarType.info,
                                icon: Icons.notifications_active_outlined,
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Live Telecast Control Bar
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey[300]!,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: primaryNavy.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: _isLiveTelecastActive
                                          ? Colors.redAccent
                                          : Colors.grey,
                                      boxShadow: [
                                        if (_isLiveTelecastActive)
                                          const BoxShadow(
                                            color: Colors.redAccent,
                                            blurRadius: 8,
                                            spreadRadius: 2,
                                          ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _isLiveTelecastActive
                                              ? '🔴 LIVE Telecast Stream Active'
                                              : 'Stream Offline',
                                          style: const TextStyle(
                                            color: primaryNavy,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          _isLiveTelecastActive
                                              ? '1.2K Viewers Watching on User App'
                                              : 'Tap to start live stream feed',
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const LiveTelecastScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: primaryNavy,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  _isLiveTelecastActive
                                      ? 'CONTROL'
                                      : 'START LIVE',
                                  style: const TextStyle(
                                    color: goldAccent,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Main Body Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12.0, vertical: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // SECTION TITLE: QUICK ACCESS MODULE BUTTONS
                      const Text(
                        'Quick Access',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: primaryNavy,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 6 QUICK ACCESS MODULE BUTTONS
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 2.15,
                        children: [
                          // 1. Hukamnama Screen
                          _QuickAccessButton(
                            title: 'Hukamnama',
                            subtitle: 'Daily Sacred Reading',
                            icon: Icons.menu_book_rounded,
                            cardColor: const Color(0xFFFFFDE7),
                            borderColor: const Color(0xFFFFE082),
                            iconBoxColor: const Color(0xFFFFF3C4),
                            iconColor: const Color(0xFFD84315),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const HukamnamaScreen(),
                                ),
                              );
                            },
                          ),

                          // 2. Annual Calendar Screen
                          _QuickAccessButton(
                            title: 'Annual Calendar',
                            subtitle: 'Gurpurabs & Sangrand',
                            badgeText: 'NEW',
                            icon: Icons.calendar_month_rounded,
                            cardColor: const Color(0xFFF3E5F5),
                            borderColor: const Color(0xFFE1BEE7),
                            iconBoxColor: const Color(0xFFE1BEE7),
                            iconColor: const Color(0xFF7B1FA2),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const CalendarScreen(),
                                ),
                              );
                            },
                          ),

                          // 3. Events Screen
                          _QuickAccessButton(
                            title: 'Events',
                            subtitle: 'Upcoming Programs',
                            icon: Icons.event_note_rounded,
                            cardColor: const Color(0xFFE1F5FE),
                            borderColor: const Color(0xFFB3E5FC),
                            iconBoxColor: const Color(0xFFB3E5FC),
                            iconColor: const Color(0xFF0288D1),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const EventsScreen(),
                                ),
                              );
                            },
                          ),

                          // 4. Donations Screen
                          _QuickAccessButton(
                            title: 'Donations',
                            subtitle: 'Online Seva',
                            icon: Icons.volunteer_activism_rounded,
                            cardColor: const Color(0xFFE8F5E9),
                            borderColor: const Color(0xFFC8E6C9),
                            iconBoxColor: const Color(0xFFC8E6C9),
                            iconColor: const Color(0xFF2E7D32),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const DonationsScreen(),
                                ),
                              );
                            },
                          ),

                          // 5. Announcements Screen
                          _QuickAccessButton(
                            title: 'Announcements',
                            subtitle: 'Latest Updates',
                            icon: Icons.notifications_active_rounded,
                            cardColor: const Color(0xFFFFF3E0),
                            borderColor: const Color(0xFFFFCC80),
                            iconBoxColor: const Color(0xFFFFCC80),
                            iconColor: const Color(0xFFE65100),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const AnnouncementsScreen(),
                                ),
                              );
                            },
                          ),

                          // 6. Live Telecast Screen
                          _QuickAccessButton(
                            title: 'Live Telecast',
                            subtitle: 'Watch Live Stream',
                            icon: Icons.live_tv_rounded,
                            cardColor: const Color(0xFFFFEBEE),
                            borderColor: const Color(0xFFFFCDD2),
                            iconBoxColor: const Color(0xFFFFCDD2),
                            iconColor: const Color(0xFFC62828),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const LiveTelecastScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // SANGAT SUBMISSIONS & PENDING USER APP REQUESTS CARD
                      Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: primaryNavy.withValues(alpha: 0.06),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: primaryNavy
                                              .withValues(alpha: 0.08),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.inbox_rounded,
                                          color: primaryNavy,
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Expanded(
                                        child: Text(
                                          'Pending App Requests',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: primaryNavy,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: primaryNavy,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    '14 Pending',
                                    style: TextStyle(
                                      color: goldAccent,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            const Divider(height: 1),
                            const SizedBox(height: 14),
                            const _PendingUserAppItem(
                              title: 'Online Donation Verification',
                              sangatDetails: '\$ 250 by S. Harjit Singh',
                              timeAgo: 'Submitted via User App • 10m ago',
                              actionText: 'Verify & Send',
                              icon: Icons.receipt_long_rounded,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(height: 1),
                            ),
                            const _PendingUserAppItem(
                              title: 'Akhand Path Slot Request',
                              sangatDetails:
                                  'Bhai Jaswinder Singh (Vancouver)',
                              timeAgo: 'Requested for: 18th Jan 2025',
                              actionText: 'Approve Slot',
                              icon: Icons.auto_stories_rounded,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(height: 1),
                            ),
                            const _PendingUserAppItem(
                              title: 'Special Ardas Submission',
                              sangatDetails: 'Bibi Harpreet Kaur & Family',
                              timeAgo: 'Submitted via User App',
                              actionText: 'Add to Ardas',
                              icon: Icons.volunteer_activism_rounded,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // LIVE FEED ACTIVE ON USER APP DASHBOARD CARD
                      Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: primaryNavy.withValues(alpha: 0.06),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF2E7D32)
                                              .withValues(alpha: 0.1),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.sensors_rounded,
                                          color: Color(0xFF2E7D32),
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Expanded(
                                        child: Text(
                                          'Active on User App Feed',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: primaryNavy,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2E7D32)
                                        .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        size: 8,
                                        color: Color(0xFF2E7D32),
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Live Sync',
                                        style: TextStyle(
                                          color: Color(0xFF2E7D32),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            const Divider(height: 1),
                            const SizedBox(height: 14),
                            const _ActiveFeedItem(
                              moduleName: 'Live Telecast',
                              detail: 'Morning Kirtan • Hazuri Ragi Jatha',
                              status: 'LIVE NOW (1.2K)',
                              isLive: true,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(height: 1),
                            ),
                            const _ActiveFeedItem(
                              moduleName: 'Hukamnama Sahib',
                              detail: 'Ang 684 • Sorath Mahalla 5',
                              status: 'Active on Feed',
                              isLive: false,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(height: 1),
                            ),
                            const _ActiveFeedItem(
                              moduleName: 'Upcoming Program',
                              detail:
                                  'Sunday Special Kirtan Darbar (12th Jan)',
                              status: 'Scheduled',
                              isLive: false,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Quick Access Module Button Widget
class _QuickAccessButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? badgeText;
  final IconData icon;
  final Color cardColor;
  final Color borderColor;
  final Color iconBoxColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _QuickAccessButton({
    required this.title,
    required this.subtitle,
    this.badgeText,
    required this.icon,
    required this.cardColor,
    required this.borderColor,
    required this.iconBoxColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: borderColor,
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon Square Box
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: iconBoxColor,
                      width: 1.2,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 20,
                  ),
                ),
                if (badgeText != null)
                  Positioned(
                    top: -6,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: const Color(0xFF7B1FA2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        badgeText!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 8),

            // Title & Subtitle Column
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: primaryNavy,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey[600],
                      ),
                    ),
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

class _PendingUserAppItem extends StatelessWidget {
  final String title;
  final String sangatDetails;
  final String timeAgo;
  final String actionText;
  final IconData icon;

  const _PendingUserAppItem({
    required this.title,
    required this.sangatDetails,
    required this.timeAgo,
    required this.actionText,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: primaryNavy.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: primaryNavy, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                sangatDetails,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1565C0),
                ),
              ),
              Text(
                timeAgo,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        ElevatedButton(
          onPressed: () {
            showTopSnackBar(
              context,
              'Approved & Synced to User App!',
              type: SnackBarType.success,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryNavy,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            actionText,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActiveFeedItem extends StatelessWidget {
  final String moduleName;
  final String detail;
  final String status;
  final bool isLive;

  const _ActiveFeedItem({
    required this.moduleName,
    required this.detail,
    required this.status,
    required this.isLive,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          isLive ? Icons.sensors_rounded : Icons.check_circle_outline_rounded,
          color: isLive ? Colors.redAccent : const Color(0xFF2E7D32),
          size: 18,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                moduleName,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0B192C),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                detail,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
          decoration: BoxDecoration(
            color: isLive
                ? Colors.redAccent.withValues(alpha: 0.12)
                : const Color(0xFF2E7D32).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            status,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: isLive ? Colors.redAccent : const Color(0xFF2E7D32),
            ),
          ),
        ),
      ],
    );
  }
}
