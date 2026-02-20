import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {

  Color getTextColor(BuildContext context) =>
      Theme.of(context).textTheme.bodyLarge?.color ?? Colors.white;

  Color getSubTextColor(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7) ??
      Colors.grey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = getTextColor(context);
    final subText = getSubTextColor(context);
    final primaryPurple = const Color(0xff742B88);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          'Learn More',
          style: GoogleFonts.lato(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryPurple,
        elevation: 0,
        foregroundColor: Colors.white,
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

                  /// ---------- HEADER -------------
                  Center(
                    child: Text(
                      'Learn More About Credit Coins',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primaryPurple,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ----------- EXPLANATION BOX -----------
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.dividerColor.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      "Credit Coins can be used to unlock premium features such as:\n\n"
                      "• Viewing complete property owner details\n"
                      "• Boosting your listings to get more visibility\n"
                      "• Highlighting your ads for faster sale\n"
                      "• Sending priority messages to sellers/buyers\n\n"
                      "Coins never expire and can be used anytime.",
                      style: GoogleFonts.lato(
                        fontSize: 15,
                        height: 1.5,
                        color: textColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ---------- HEADLINE ----------
                  Text(
                    "How to Earn Coins?",
                    style: GoogleFonts.lato(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryPurple,
                    ),
                  ),
                  const SizedBox(height: 10),

                  _buildBullet(textColor, subText,
                      "Complete your profile to earn bonus coins."),
                  _buildBullet(textColor, subText,
                      "Refer friends and get reward coins when they sign up."),
                  _buildBullet(textColor, subText,
                      "List properties regularly to gain more credits."),

                  const SizedBox(height: 25),

                  Text(
                    "How to Use Coins?",
                    style: GoogleFonts.lato(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryPurple,
                    ),
                  ),
                  const SizedBox(height: 10),

                  _buildBullet(textColor, subText,
                      "Use coins to unlock premium contact details."),
                  _buildBullet(textColor, subText,
                      "Boost your property for high visibility."),
                  _buildBullet(textColor, subText,
                      "Send instant priority messages."),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Reusable bullet row (theme-aware)
  Widget _buildBullet(Color mainColor, Color subColor, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 6.0, bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("•  ", style: TextStyle(fontSize: 18, color: mainColor)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.lato(
                fontSize: 15,
                height: 1.45,
                color: mainColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
