import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  bool _isAgreed = false;

  Color getTextColor(BuildContext context) =>
      Theme.of(context).textTheme.bodyLarge?.color ?? Colors.white;

  Color getSubText(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7) ??
      Colors.grey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryPurple = const Color(0xff742B88);
    final textColor = getTextColor(context);
    final subText = getSubText(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Terms & Privacy Policy',
          style: GoogleFonts.lato(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Center(
                    child: Text(
                      'Privacy Policy',
                      style: GoogleFonts.lato(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primaryPurple,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Center(
                    child: Text(
                      'Last updated: December 2, 2025',
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        color: subText,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildSectionTitle('Introduction'),
                  _buildParagraph(
                    'This Privacy Policy describes the policies…',
                    textColor,
                  ),
                  _buildParagraph(
                    'By installing and using the Application…',
                    textColor,
                  ),

                  const SizedBox(height: 20),

                  _buildSectionTitle('1. Interpretation and Definitions'),
                  _buildSubTitle('Definitions', textColor),
                  _buildParagraph('For the purposes of this Privacy Policy:', textColor),

                  _buildBulletPoint('Account: A unique…', textColor),
                  _buildBulletPoint('Affiliate: An entity…', textColor),
                  _buildBulletPoint('Application: Refers…', textColor),
                  _buildBulletPoint('Company…', textColor),
                  _buildBulletPoint('Country: India.', textColor),
                  _buildBulletPoint('Device: Any mobile device…', textColor),
                  _buildBulletPoint('Personal Data…', textColor),
                  _buildBulletPoint('Service: The Application.', textColor),
                  _buildBulletPoint('Usage Data: Automatically collected…', textColor),
                  _buildBulletPoint('You: The individual user.', textColor),

                  const SizedBox(height: 20),

                  _buildSectionTitle('2. Collecting and Using Your Personal Data'),
                  _buildSubTitle('A. Types of Data Collected', textColor),
                  _buildSubTitle('I. Personal Data:', textColor),
                  _buildParagraph('Information you voluntarily provide…', textColor),

                  _buildBulletPoint('Email address', textColor),
                  _buildBulletPoint('First and last name', textColor),
                  _buildBulletPoint('Phone number', textColor),

                  _buildSubTitle('II. Usage Data:', textColor),
                  _buildParagraph('Data collected automatically…', textColor),

                  _buildBulletPoint('Device Data…', textColor),
                  _buildBulletPoint('App usage…', textColor),
                  _buildBulletPoint('IP Address…', textColor),

                  const SizedBox(height: 20),

                  _buildSectionTitle('3. Permissions We May Request'),
                  _buildParagraph('We may request access to:', textColor),

                  _buildBulletPoint('Location services', textColor),
                  _buildBulletPoint('Camera / Photos', textColor),
                  _buildBulletPoint('Notifications', textColor),
                  _buildBulletPoint('Storage access', textColor),

                  const SizedBox(height: 20),

                  _buildSectionTitle('4. Disclosure of Your Personal Data'),
                  _buildParagraph(
                      'We may disclose your Personal Data under these conditions:',
                      textColor),
                  _buildBulletPoint('Service Providers…', textColor),
                  _buildBulletPoint('Legal obligations…', textColor),
                  _buildBulletPoint('Business transfers…', textColor),

                  const SizedBox(height: 20),

                  // AGREEMENT CHECKBOX PANEL
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: theme.dividerColor.withOpacity(0.5),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _isAgreed,
                          onChanged: (v) => setState(() => _isAgreed = v!),
                          activeColor: primaryPurple,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'I have read and agree to the Terms & Privacy Policy.',
                            style: GoogleFonts.lato(
                              fontSize: 14,
                              color: textColor,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // BOTTOM FIXED BUTTON
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(
                top: BorderSide(
                  color: theme.dividerColor.withOpacity(0.3),
                ),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isAgreed ? () => Navigator.pop(context) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Continue',
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // ========== REUSABLE TEXT WIDGETS ==========

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: const Color(0xff742B88),
        ),
      ),
    );
  }

  Widget _buildSubTitle(String text, Color txt) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 4.0),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: txt,
        ),
      ),
    );
  }

  Widget _buildParagraph(String text, Color txt) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontSize: 14,
          color: txt.withOpacity(0.9),
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text, Color txt) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(color: txt, fontSize: 16)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.lato(
                fontSize: 14,
                color: txt.withOpacity(0.9),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
