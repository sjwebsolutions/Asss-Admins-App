import 'package:flutter/material.dart';
import '../../../utils/custom_snackbar.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _ragiController = TextEditingController();
  final _timeController = TextEditingController();

  final List<Map<String, String>> _eventsList = [
    {
      'title': 'Sunday Kirtan Darbar & Asa Di Var',
      'ragi': 'Bhai Gurdev Singh Ji (Hazuri Ragi)',
      'time': '12 Jan 2025 • 06:30 AM - 01:30 PM',
    },
    {
      'title': 'Mahi Chhatra Special Samagam',
      'ragi': 'Bhai Manpreet Singh Ji Kanpuri',
      'time': '19 Jan 2025 • 06:00 PM - 09:30 PM',
    },
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _ragiController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _addProgram() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _eventsList.add({
          'title': _titleController.text.trim(),
          'ragi': _ragiController.text.trim(),
          'time': _timeController.text.trim(),
        });
        _titleController.clear();
        _ragiController.clear();
        _timeController.clear();
      });

      showTopSnackBar(
        context,
        'New Event Published to User App Feed!',
        type: SnackBarType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);
    const goldAccent = Color(0xFFFFB200);

    return Scaffold(
      appBar: AppBar(
        title: const Text('EVENTS & PROGRAMS PUBLISHER'),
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
                'Publish Kirtan & Samagam Events',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Add new upcoming programs to display on the Sangat User App Events tab.',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              const SizedBox(height: 20),

              // Add Event Form Card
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
                            labelText: 'Samagam / Event Title',
                            prefixIcon:
                                const Icon(Icons.event, color: primaryNavy),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? 'Enter event title' : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _ragiController,
                          decoration: InputDecoration(
                            labelText: 'Ragi Jatha / Speaker Name',
                            prefixIcon:
                                const Icon(Icons.person, color: primaryNavy),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? 'Enter Ragi name' : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _timeController,
                          decoration: InputDecoration(
                            labelText: 'Date & Time (e.g. 15 Jan • 06:00 PM)',
                            prefixIcon: const Icon(Icons.access_time,
                                color: primaryNavy),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? 'Enter time details' : null,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: _addProgram,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryNavy,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.publish, color: goldAccent),
                            label: const Text('PUBLISH EVENT TO APP'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Published Events Active on User App',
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
                itemCount: _eventsList.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final ev = _eventsList[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        backgroundColor: primaryNavy.withValues(alpha: 0.1),
                        child: const Icon(Icons.event_available,
                            color: primaryNavy),
                      ),
                      title: Text(ev['title']!,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 2),
                          Text(ev['ragi']!,
                              style: const TextStyle(
                                  color: primaryNavy,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(ev['time']!,
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 12)),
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
