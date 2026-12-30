import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/custom_snackbar.dart';
import 'dashboard_screen.dart';

class MainScreen extends StatefulWidget {
  final String adminRole;

  const MainScreen({
    super.key,
    this.adminRole = 'Super Admin',
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(adminRole: widget.adminRole),
      const SevaManagementScreen(),
      const AccountsScreen(),
      ProfileScreen(adminRole: widget.adminRole),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: _selectedIndex,
          children: _screens,
        ),
        bottomNavigationBar: _buildCustomBottomNavBar(),
      ),
    );
  }

  Widget _buildCustomBottomNavBar() {
    const primaryNavy = Color(0xFF0B192C);
    const darkNavy = Color(0xFF060E1A);
    const goldAccent = Color(0xFFFFB200);

    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    final List<Map<String, dynamic>> navItems = [
      {
        'label': 'Dashboard',
        'icon': Icons.grid_view_outlined,
        'activeIcon': Icons.grid_view_rounded,
      },
      {
        'label': 'Seva Roster',
        'icon': Icons.handshake_outlined,
        'activeIcon': Icons.handshake_rounded,
      },
      {
        'label': 'Accounts',
        'icon': Icons.account_balance_wallet_outlined,
        'activeIcon': Icons.account_balance_wallet_rounded,
      },
      {
        'label': 'Profile',
        'icon': Icons.person_outline_rounded,
        'activeIcon': Icons.person_rounded,
      },
    ];

    final navBarWidget = Container(
      margin: EdgeInsets.only(
        top: 10,
        left: 10,
        right: 10,
        bottom: isIOS ? 25 : 0,
      ),
      decoration: BoxDecoration(
        color: darkNavy,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: primaryNavy.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(navItems.length, (index) {
            final item = navItems[index];
            final isSelected = _selectedIndex == index;

            return InkWell(
              onTap: () => _onItemTapped(index),
              borderRadius: BorderRadius.circular(8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isSelected
                          ? item['activeIcon'] as IconData
                          : item['icon'] as IconData,
                      color: isSelected ? goldAccent : Colors.white60,
                      size: 22,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected ? goldAccent : Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );

    return isIOS
        ? navBarWidget
        : SafeArea(
            bottom: true,
            child: navBarWidget,
          );
  }
}

// ============================================================================
// 1. SEVA ROSTER & VOLUNTEERS MANAGEMENT SCREEN
// ============================================================================
class SevaManagementScreen extends StatefulWidget {
  const SevaManagementScreen({super.key});

  @override
  State<SevaManagementScreen> createState() => _SevaManagementScreenState();
}

class _SevaManagementScreenState extends State<SevaManagementScreen> {
  final List<Map<String, dynamic>> _sevaDepts = [
    {
      'title': 'Langar Hall Seva',
      'desc': 'Preparation, Serving, Utensils & Cleanliness',
      'count': '14 Sevadars assigned today',
      'icon': Icons.soup_kitchen_rounded,
      'color': const Color(0xFFD84315),
    },
    {
      'title': 'Jora Ghar Seva',
      'desc': 'Footwear counter management & Shoe care',
      'count': '6 Sevadars active',
      'icon': Icons.dry_cleaning_rounded,
      'color': const Color(0xFF1565C0),
    },
    {
      'title': 'Kirtan & Stage Setup',
      'desc': 'Audio, Sound system & Samagam broadcast',
      'count': '4 Technical Sevadars',
      'icon': Icons.mic_external_on_rounded,
      'color': const Color(0xFF6A1B9A),
    },
    {
      'title': 'Parking & Traffic Security',
      'desc': 'Vehicle management & Safety control',
      'count': '8 Guards on duty',
      'icon': Icons.local_parking_rounded,
      'color': const Color(0xFF2E7D32),
    },
    {
      'title': 'Parikrama & Hall Cleanliness',
      'desc': 'Main Gurdwara Hall & Campus Maintenance',
      'count': '6 Volunteers',
      'icon': Icons.cleaning_services_rounded,
      'color': const Color(0xFFE65100),
    },
  ];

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Seva Roster & Volunteers',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: primaryNavy,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Sri Akali Singh Gurdwara Volunteers',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () => _showAssignSevaDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryNavy,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                      ),
                      icon: const Icon(Icons.add, color: goldAccent, size: 16),
                      label: const Text(
                        'Assign Seva',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Active Volunteers Stat Summary Card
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
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const _SevaStatItem(
                        number: '38',
                        label: 'Active Sevadars',
                        icon: Icons.people_alt_rounded,
                        color: Color(0xFF1565C0),
                      ),
                      Container(
                          width: 1, height: 40, color: Colors.grey[300]),
                      const _SevaStatItem(
                        number: '5',
                        label: 'Seva Departments',
                        icon: Icons.list_alt_rounded,
                        color: Color(0xFF2E7D32),
                      ),
                      Container(
                          width: 1, height: 40, color: Colors.grey[300]),
                      const _SevaStatItem(
                        number: '100%',
                        label: 'Slots Filled',
                        icon: Icons.check_circle_rounded,
                        color: Color(0xFFE65100),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Department Seva Rosters',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                const SizedBox(height: 10),

                // Seva Department Cards List
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _sevaDepts.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final dept = _sevaDepts[index];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: primaryNavy.withValues(alpha: 0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: (dept['color'] as Color)
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              dept['icon'] as IconData,
                              color: dept['color'] as Color,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dept['title'] as String,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: primaryNavy,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  dept['desc'] as String,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  dept['count'] as String,
                                  style: const TextStyle(
                                    color: goldAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.arrow_forward_ios_rounded,
                                size: 16, color: primaryNavy),
                            onPressed: () => _showAssignSevaDialog(context),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAssignSevaDialog(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          top: 24,
          left: 20,
          right: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Assign New Seva Duty',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              decoration: InputDecoration(
                labelText: 'Sevadar / Volunteer Name',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                labelText: 'Department (e.g. Langar Hall, Jora Ghar)',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                labelText: 'Shift Timing (e.g. 08:00 AM - 01:00 PM)',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryNavy,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  showTopSnackBar(
                    context,
                    'Seva Duty Assigned Successfully!',
                    type: SnackBarType.success,
                  );
                },
                child: const Text('CONFIRM SEVA ASSIGNMENT',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SevaStatItem extends StatelessWidget {
  final String number;
  final String label;
  final IconData icon;
  final Color color;

  const _SevaStatItem({
    required this.number,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(
          number,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: Color(0xFF0B192C),
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 2. GOLAK & TREASURY ACCOUNTS SCREEN
// ============================================================================
class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key});

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  final List<Map<String, String>> _transactions = [
    {
      'title': 'Sunday Cash Golak Count',
      'amount': '+\$ 8,450',
      'date': '12 Jan 2025 • Cash Audit',
      'isIncome': 'true',
    },
    {
      'title': 'Online App Donations Today',
      'amount': '+\$ 2,450',
      'date': 'Today • 18 Receipts',
      'isIncome': 'true',
    },
    {
      'title': 'Langar Grocery Purchase',
      'amount': '-\$ 1,200',
      'date': '10 Jan 2025 • Expense',
      'isIncome': 'false',
    },
    {
      'title': 'Building Hydro & Utilities',
      'amount': '-\$ 850',
      'date': '08 Jan 2025 • Expense',
      'isIncome': 'false',
    },
  ];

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Golak & Treasury Accounts',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: primaryNavy,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Sri Akali Singh Gurdwara Finance',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () => _showLogEntryDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryNavy,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                      ),
                      icon: const Icon(Icons.add, color: goldAccent, size: 16),
                      label: const Text(
                        'Record Entry',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Treasury Balance Card
                Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF060E1A), primaryNavy, Color(0xFF1E3E62)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: primaryNavy.withValues(alpha: 0.25),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Text(
                              'TOTAL GOLAK & TREASURY BALANCE',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: goldAccent.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: goldAccent),
                            ),
                            child: const Text(
                              'AUDITED 2025',
                              style: TextStyle(
                                color: goldAccent,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        '\$ 42,850.00',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.white24, height: 1),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          _AccountSubStat(
                            label: 'Online App Golak',
                            amount: '\$ 18,400',
                          ),
                          _AccountSubStat(
                            label: 'Cash Golak Box',
                            amount: '\$ 24,450',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Recent Transactions & Audit Log',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                const SizedBox(height: 10),

                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _transactions.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final t = _transactions[index];
                    final isIncome = t['isIncome'] == 'true';

                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: primaryNavy.withValues(alpha: 0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isIncome
                                  ? const Color(0xFF2E7D32).withValues(alpha: 0.1)
                                  : Colors.redAccent.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isIncome
                                  ? Icons.arrow_downward_rounded
                                  : Icons.arrow_upward_rounded,
                              color: isIncome
                                  ? const Color(0xFF2E7D32)
                                  : Colors.redAccent,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t['title']!,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: primaryNavy,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  t['date']!,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            t['amount']!,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: isIncome
                                  ? const Color(0xFF2E7D32)
                                  : Colors.redAccent,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLogEntryDialog(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          top: 24,
          left: 20,
          right: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Record Treasury Entry',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              decoration: InputDecoration(
                labelText: 'Entry Description (e.g. Sunday Golak Opening)',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount (\$) ',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryNavy,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  showTopSnackBar(
                    context,
                    'Treasury Entry Logged & Audited!',
                    type: SnackBarType.success,
                  );
                },
                child: const Text('SAVE TREASURY ENTRY',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountSubStat extends StatelessWidget {
  final String label;
  final String amount;

  const _AccountSubStat({
    required this.label,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          amount,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 3. ADMIN PROFILE & GOVERNANCE SETTINGS SCREEN
// ============================================================================
class ProfileScreen extends StatelessWidget {
  final String adminRole;

  const ProfileScreen({
    super.key,
    required this.adminRole,
  });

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
            child: Column(
              children: [
                // Top Header Title
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Admin Profile',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: primaryNavy,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Admin Profile Header Card
                Container(
                  padding: const EdgeInsets.all(20.0),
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
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: goldAccent, width: 2.5),
                          color: Colors.white,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Image.asset(
                            'assets/images/app_icon.png',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.person,
                                    size: 40, color: primaryNavy),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Sardar Jagjit Singh',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: primaryNavy,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: primaryNavy,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          adminRole,
                          style: const TextStyle(
                            color: goldAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sri Akali Singh Gurdwara Committee • Vancouver, BC',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Settings List Card (Wrapped in Material to fix ListTile background ink splash assertion)
                Material(
                  color: Colors.transparent,
                  child: Container(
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
                    ),
                    child: Column(
                      children: [
                        _ProfileTile(
                          icon: Icons.shield_outlined,
                          title: 'Admin Permissions & Access Control',
                          onTap: () => _showComingSoon(
                              context, 'Admin Permissions & Access Control'),
                        ),
                        const Divider(height: 1),
                        _ProfileTile(
                          icon: Icons.sync_rounded,
                          title: 'User App Sync & Live Telecast Settings',
                          onTap: () => _showComingSoon(
                              context, 'User App Sync Settings'),
                        ),
                        const Divider(height: 1),
                        _ProfileTile(
                          icon: Icons.language_rounded,
                          title: 'App Language (Gurmukhi ੴ / English / Punjabi)',
                          onTap: () => _showComingSoon(
                              context, 'App Language Selection'),
                        ),
                        const Divider(height: 1),
                        _ProfileTile(
                          icon: Icons.gavel_rounded,
                          title: 'Gurdwara Management Guidelines & By-laws',
                          onTap: () => _showComingSoon(
                              context, 'Management Guidelines & By-laws'),
                        ),
                        const Divider(height: 1),
                        _ProfileTile(
                          icon: Icons.logout_rounded,
                          title: 'Log Out',
                          textColor: Colors.redAccent,
                          iconColor: Colors.redAccent,
                          onTap: () {
                            Navigator.of(context).pushNamedAndRemoveUntil(
                                '/', (route) => false);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String featureTitle) {
    showTopSnackBar(
      context,
      '$featureTitle is active & syncing in upcoming release.',
      type: SnackBarType.info,
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? textColor;
  final Color? iconColor;
  final VoidCallback onTap;

  const _ProfileTile({
    required this.icon,
    required this.title,
    this.textColor,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);

    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? primaryNavy),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: textColor ?? primaryNavy,
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, size: 20),
        onTap: onTap,
      ),
    );
  }
}
