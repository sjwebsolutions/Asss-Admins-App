import 'package:flutter/material.dart';
import '../../../utils/custom_snackbar.dart';

class HukamnamaScreen extends StatefulWidget {
  const HukamnamaScreen({super.key});

  @override
  State<HukamnamaScreen> createState() => _HukamnamaScreenState();
}

class _HukamnamaScreenState extends State<HukamnamaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _angController = TextEditingController(text: '684');
  final _raagController = TextEditingController(text: 'Sorath Mahalla 5');
  final _gurmukhiController = TextEditingController(
      text: 'ਸੋਰਠਿ ਮਹਲਾ ੫ ॥ ਗੁਰਿ ਪੂਰੈ ਪੂਰੀ ਕੀਨੀ ॥ ਬਖਸ ਅਪੁਨੀ ਕਰਿ ਦੀਨੀ ॥');
  final _translationController = TextEditingController(
      text:
          'Sorath, Fifth Mehl: The Perfect Guru has perfectly fulfilled my desires. Giving His blessing, He has bestowed mercy upon me.');

  @override
  void dispose() {
    _angController.dispose();
    _raagController.dispose();
    _gurmukhiController.dispose();
    _translationController.dispose();
    super.dispose();
  }

  void _publishHukamnama() {
    if (_formKey.currentState?.validate() ?? false) {
      showTopSnackBar(
        context,
        'Hukamnama Sahib Published to User App Successfully!',
        type: SnackBarType.success,
        icon: Icons.auto_awesome_rounded,
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryNavy = Color(0xFF0B192C);
    const goldAccent = Color(0xFFFFB200);

    return Scaffold(
      appBar: AppBar(
        title: const Text('HUKAMNAMA SAHIB MANAGER'),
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Publish Today\'s Hukamnama Sahib',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primaryNavy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Enter Ang number, Raag, Gurmukhi verse and English translation for the User App.',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                const SizedBox(height: 24),

                // Ang & Raag Row
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _angController,
                        decoration: InputDecoration(
                          labelText: 'Ang Number',
                          hintText: 'e.g. 684',
                          prefixIcon:
                              const Icon(Icons.menu_book, color: primaryNavy),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (v) =>
                            v!.isEmpty ? 'Enter Ang number' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _raagController,
                        decoration: InputDecoration(
                          labelText: 'Raag / Mahalla',
                          hintText: 'e.g. Sorath M:5',
                          prefixIcon:
                              const Icon(Icons.music_note, color: primaryNavy),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (v) => v!.isEmpty ? 'Enter Raag info' : null,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Gurmukhi Text
                const Text(
                  'Gurmukhi Verse (ਮੁੱਖ ਵਾਕ)',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: primaryNavy),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _gurmukhiController,
                  maxLines: 4,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    hintText: 'Enter Gurmukhi text here...',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (v) => v!.isEmpty ? 'Enter Gurmukhi verse' : null,
                ),

                const SizedBox(height: 16),

                // Translation Text
                const Text(
                  'English Translation',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: primaryNavy),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _translationController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Enter English translation here...',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (v) => v!.isEmpty ? 'Enter Translation' : null,
                ),

                const SizedBox(height: 28),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _publishHukamnama,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryNavy,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.send_rounded, color: goldAccent),
                    label: const Text(
                      'PUBLISH TO USER APP NOW',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
