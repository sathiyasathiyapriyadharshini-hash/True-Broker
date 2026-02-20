import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  bool _isAgreed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.white;
    final secondaryText = theme.brightness == Brightness.dark
        ? Colors.white70
        : Colors.grey[700];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Terms & Services',
          style: GoogleFonts.lato(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xff742B88),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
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
                  // Header Title
                  Center(
                    child: Text(
                      'Privacy Policy',
                      style: GoogleFonts.lato(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xff742B88),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'Last updated: December 2, 2025',
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        color: secondaryText,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // CONTENT SECTIONS
                  _buildSectionTitle("Introduction"),
                  _buildParagraph(
                    "This Privacy Policy describes the policies and procedures of Truebroker regarding the collection, use, disclosure, and protection of your information when you use the Truebroker mobile application.",
                    textColor,
                  ),
                  _buildParagraph(
                    "By installing and using the Application, you acknowledge and agree to the collection and use of information in accordance with this Privacy Policy.",
                    textColor,
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle("1. Interpretation and Definitions"),

                  _buildSubTitle("Definitions"),
                  _buildParagraph("For the purposes of this Privacy Policy:", textColor),

                  _buildBulletPoint("Account: A unique, user-specific account created to access the Service.", textColor),
                  _buildBulletPoint("Affiliate: An entity controlled by or under common control with Truebroker.", textColor),
                  _buildBulletPoint("Application: Refers to the Truebroker mobile software app.", textColor),
                  _buildBulletPoint("Company: Refers to Truebroker, located in Coimbatore.", textColor),
                  _buildBulletPoint("Personal Data: Any information relating to an identifiable person.", textColor),
                  _buildBulletPoint("Service: Refers to the Application.", textColor),
                  _buildBulletPoint("Usage Data: Data collected automatically from device usage.", textColor),

                  const SizedBox(height: 20),
                  _buildSectionTitle("2. Collecting & Using Your Personal Data"),

                  _buildSubTitle("A. Types of Data Collected"),
                  _buildSubTitle("I. Personal Data (Provided by You)"),
                  _buildParagraph("Information you provide when registering:", textColor),
                  _buildBulletPoint("Email, Name, Phone", textColor),
                  _buildBulletPoint("Address Details", textColor),

                  _buildSubTitle("II. Usage Data (Automatic Collection)"),
                  _buildBulletPoint("Device Type, System Version", textColor),
                  _buildBulletPoint("IP Address, Crash Reports", textColor),

                  _buildSubTitle("III. Location Data"),
                  _buildParagraph(
                    "Location is collected only if you grant permission, used for nearby properties.",
                    textColor,
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle("3. Permissions We Request"),
                  _buildBulletPoint("Location Access", textColor),
                  _buildBulletPoint("Camera & Photos", textColor),
                  _buildBulletPoint("Storage Access", textColor),
                  _buildBulletPoint("Notifications", textColor),

                  const SizedBox(height: 20),
                  _buildSectionTitle("4. Disclosure of Personal Data"),
                  _buildBulletPoint("Service Providers", textColor),
                  _buildBulletPoint("Legal Requirements", textColor),
                  _buildBulletPoint("Business Transfers", textColor),

                  const SizedBox(height: 20),
                  _buildSectionTitle("5. Retention & Security"),
                  _buildParagraph(
                    "We retain your data only as long as needed. While we use secure practices, no system is 100% secure.",
                    textColor,
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle("6. Your Rights"),
                  _buildParagraph(
                    "You may request correction, deletion, or limitation of your personal data.",
                    textColor,
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle("7. Children's Privacy"),
                  _buildParagraph(
                    "We do not knowingly collect information from users under 13.",
                    textColor,
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle("8. Changes to Policy"),
                  _buildParagraph(
                    "We may update this policy anytime. Check back for changes.",
                    textColor,
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle("9. Contact Us"),
                  _buildBulletPoint("Email: truebroker22@gmail.com", textColor),
                  _buildBulletPoint("Phone: 9047834783", textColor),

                  const SizedBox(height: 30),

                  // AGREEMENT BOX
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: theme.dividerColor.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _isAgreed,
                          onChanged: (v) => setState(() => _isAgreed = v ?? false),
                          activeColor: const Color(0xff742B88),
                          checkColor: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "I have read and agree to the Terms & Privacy Policy.",
                            style: GoogleFonts.lato(
                              fontSize: 14,
                              color: textColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // FIXED BOTTOM BUTTON
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(
                top: BorderSide(color: theme.dividerColor.withOpacity(0.3)),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isAgreed ? () => Navigator.pop(context) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff742B88),
                  disabledBackgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Continue",
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // -------------------- REUSABLE WIDGETS --------------------

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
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

  Widget _buildSubTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.lightBlue,
        ),
      ),
    );
  }

  Widget _buildParagraph(String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontSize: 14,
          color: textColor.withOpacity(0.9),
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ", style: TextStyle(color: textColor)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.lato(
                fontSize: 14,
                color: textColor.withOpacity(0.9),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
