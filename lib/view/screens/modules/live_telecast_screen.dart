import 'package:flutter/material.dart';
import '../../../utils/custom_snackbar.dart';

class LiveTelecastScreen extends StatefulWidget {
  const LiveTelecastScreen({super.key});

  @override
  State<LiveTelecastScreen> createState() => _LiveTelecastScreenState();
}

class _LiveTelecastScreenState extends State<LiveTelecastScreen> {
  bool _isStreaming = true;
  final _urlController = TextEditingController(
      text: 'https://youtube.com/live/akalisingh_live_stream');
  final _streamTitleController =
      TextEditingController(text: 'Morning Kirtan • Hazuri Ragi Jatha');

  @override
  void dispose() {
    _urlController.dispose();
    _streamTitleController.dispose();
    super.dispose();
  }

  void _saveStreamSettings() {
    showTopSnackBar(
      context,
      'Live Telecast Feed Updated on User App!',
      type: SnackBarType.success,
      icon: Icons.live_tv_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);
    const goldAccent = Color(0xFFFFB200);

    return Scaffold(
      appBar: AppBar(
        title: const Text('LIVE TELECAST STREAM CONTROL'),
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
                'Live Stream Feed & Broadcast Control',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryNavy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Manage YouTube Live / RTMP audio & video broadcast link displayed on User App Live Telecast card.',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              const SizedBox(height: 20),

              // Live Switch Status Card
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _isStreaming ? Colors.red : Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isStreaming
                                    ? 'STREAM ONLINE'
                                    : 'STREAM OFFLINE',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      _isStreaming ? Colors.red : Colors.grey,
                                ),
                              ),
                              Text(
                                _isStreaming
                                    ? '1,240 Viewers Currently Watching'
                                    : 'Tap switch to enable live feed',
                                style: TextStyle(
                                    fontSize: 11, color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Switch(
                        value: _isStreaming,
                        activeThumbColor: Colors.redAccent,
                        onChanged: (val) {
                          setState(() {
                            _isStreaming = val;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Stream Feed Form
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
                        'Live Stream Settings',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryNavy,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _streamTitleController,
                        decoration: InputDecoration(
                          labelText: 'Live Program Title',
                          prefixIcon:
                              const Icon(Icons.live_tv, color: primaryNavy),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _urlController,
                        decoration: InputDecoration(
                          labelText: 'YouTube Live / Stream URL',
                          prefixIcon:
                              const Icon(Icons.link, color: primaryNavy),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _saveStreamSettings,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryNavy,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon:
                              const Icon(Icons.save_rounded, color: goldAccent),
                          label: const Text('UPDATE STREAM ON USER APP'),
                        ),
                      ),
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
