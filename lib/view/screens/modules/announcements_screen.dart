import 'package:flutter/material.dart';
import '../../../utils/custom_snackbar.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  final List<Map<String, String>> _announcements = [
    {
      'title': 'Sunday Kirtan Darbar & Asa Di Var Timings',
      'body':
          'Waheguru Ji Ka Khalsa, Waheguru Ji Ki Fateh! Asa Di Var Kirtan Darbar will commence at 06:30 AM tomorrow followed by Guru Ka Langar.',
      'time': 'Sent Today • 02:15 PM',
    },
    {
      'title': 'Akhand Path Sahib Seva Announcement',
      'body':
          'Sangat is humbly invited for Akhand Path Sahib Prakash on Friday morning at 05:00 AM.',
      'time': 'Sent Yesterday • 10:00 AM',
    },
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _sendPushNotification() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _announcements.insert(0, {
          'title': _titleController.text.trim(),
          'body': _bodyController.text.trim(),
          'time': 'Sent Just Now',
        });
        _titleController.clear();
        _bodyController.clear();
      });

      showTopSnackBar(
        context,
        'Push Notification Broadcasted to 4,280 Sangat Devices!',
        type: SnackBarType.success,
        icon: Icons.campaign_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);
    const goldAccent = Color(0xFFFFB200);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PUSH ANNOUNCEMENTS MANAGER'),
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
                'Broadcast Sangat Push Notification',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Send instant notification alerts and news updates directly to all Sangat User App devices.',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              const SizedBox(height: 20),

              // Form
              Form(
                key: _formKey,
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            labelText: 'Notification Heading / Title',
                            prefixIcon:
                                const Icon(Icons.campaign, color: primaryNavy),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? 'Enter notification title' : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _bodyController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            labelText:
                                'Notification Message Body (Gurmukhi / English)',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? 'Enter message body' : null,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: _sendPushNotification,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryNavy,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon:
                                const Icon(Icons.send_rounded, color: goldAccent),
                            label: const Text('BROADCAST PUSH NOTICE NOW'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Broadcasted Push Notification History',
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
                itemCount: _announcements.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final a = _announcements[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        backgroundColor:
                            const Color(0xFFE65100).withValues(alpha: 0.1),
                        child: const Icon(Icons.notifications_active,
                            color: Color(0xFFE65100)),
                      ),
                      title: Text(a['title']!,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(a['body']!),
                          const SizedBox(height: 6),
                          Text(a['time']!,
                              style: TextStyle(
                                  fontSize: 10, color: Colors.grey[600])),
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
