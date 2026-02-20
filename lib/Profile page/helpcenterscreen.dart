import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bgColor = theme.scaffoldBackgroundColor;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.white;

    const primaryColor = Color(0xff742B88);

    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        title: Text(
          'HelpCenter',
          style: GoogleFonts.lato(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.3),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Center(
              child: Text(
                'HelpCenter',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  color: textColor, // 🔥 Dynamic for Dark Mode
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
