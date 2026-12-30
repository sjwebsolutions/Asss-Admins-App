import 'package:flutter/material.dart';
import '../../../utils/custom_snackbar.dart';

class DonationsScreen extends StatefulWidget {
  const DonationsScreen({super.key});

  @override
  State<DonationsScreen> createState() => _DonationsScreenState();
}

class _DonationsScreenState extends State<DonationsScreen> {
  final _amountController = TextEditingController();
  final _donorController = TextEditingController();

  final List<Map<String, String>> _donations = [
    {
      'donor': 'S. Harjit Singh',
      'amount': '\$ 250',
      'purpose': 'Langar Seva',
      'status': 'Verified & Receipt Sent',
      'date': 'Today • 10:20 AM',
    },
    {
      'donor': 'Bibi Manjit Kaur',
      'amount': '\$ 500',
      'purpose': 'Building Maintenance',
      'status': 'Verified & Receipt Sent',
      'date': 'Yesterday • 04:15 PM',
    },
    {
      'donor': 'Anonymous Sangat',
      'amount': '\$ 100',
      'purpose': 'Golak Online',
      'status': 'Verified & Receipt Sent',
      'date': 'Yesterday • 01:30 PM',
    },
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _donorController.dispose();
    super.dispose();
  }

  void _recordDonation() {
    if (_amountController.text.isNotEmpty &&
        _donorController.text.isNotEmpty) {
      setState(() {
        _donations.insert(0, {
          'donor': _donorController.text.trim(),
          'amount': '\$ ${_amountController.text.trim()}',
          'purpose': 'Golak / General Seva',
          'status': 'Verified & Receipt Sent',
          'date': 'Just Now',
        });
        _amountController.clear();
        _donorController.clear();
      });

      showTopSnackBar(
        context,
        'Manual Receipt Logged & Synced to User App!',
        type: SnackBarType.success,
        icon: Icons.verified_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);
    const goldAccent = Color(0xFFFFB200);

    return Scaffold(
      appBar: AppBar(
        title: const Text('DONATIONS & GOLAK AUDIT'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: primaryNavy,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12, top: 12, bottom: 12),
          child: InkWell(
            onTap: () => Navigator.maybePop(context),
            borderRadius: BorderRadius.circular(6),
            child: Container(
              width: 22,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: primaryNavy.withValues(alpha: 0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
                border: Border.all(
                  color: primaryNavy.withValues(alpha: 0.12),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: primaryNavy,
                size: 13,
              ),
            ),
          ),
        ),
      ),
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Online Seva & Donation Audit',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Verify Sangat online donations submitted from User App or record manual receipts.',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              const SizedBox(height: 20),

              // Manual Entry Card
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Record Cash / Manual Receipt',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryNavy,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _donorController,
                              decoration: InputDecoration(
                                labelText: 'Donor Sangat Name',
                                prefixIcon: const Icon(Icons.person,
                                    color: primaryNavy),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _amountController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Amount (\$) ',
                                prefixIcon: const Icon(Icons.attach_money,
                                    color: primaryNavy),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: ElevatedButton.icon(
                          onPressed: _recordDonation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryNavy,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.receipt, color: goldAccent),
                          label: const Text('GENERATE & SEND RECEIPT'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Recent User App Online Donations Log',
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
                itemCount: _donations.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final d = _donations[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            const Color(0xFF2E7D32).withValues(alpha: 0.1),
                        child: const Icon(Icons.volunteer_activism,
                            color: Color(0xFF2E7D32)),
                      ),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              d['donor']!,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            d['amount']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${d['purpose']} • ${d['date']}',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            d['status']!,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
