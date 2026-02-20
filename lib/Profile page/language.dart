import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../L1on/app_localizations.dart';
import '../provider/language_provider.dart';

class LanguageOption {
  final String code;
  final String name;
  final String subtitle;
  final String iconText;

  LanguageOption(this.code, this.name, this.subtitle, this.iconText);
}

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  final Color primaryPurple = const Color(0xff742B88);
  late String _selectedLanguage;

  final List<LanguageOption> languages = [
    LanguageOption('en', 'English', 'English', 'A'),
    LanguageOption('ta', 'தமிழ்', 'Tamil', 'த'),
    LanguageOption('hi', 'हिंदी', 'Hindi', 'आ'),
    LanguageOption('ml', 'മലയാളം', 'Malayalam', 'മ'),
    LanguageOption('kn', 'ಕನ್ನಡ', 'Kannada', 'ಕ'),
    LanguageOption('te', 'తెలుగు', 'Telugu', 'తె'),
  ];

  Widget _buildLanguageIcon(LanguageOption language) {
    return Container(
      width: 50,
      height: 50,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          language.iconText,
          style: TextStyle(
            color: Color(0xff742B88),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final languageProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );

    _selectedLanguage = languageProvider.locale.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final languageProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    final padding = MediaQuery.of(context).size.width * 0.05;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryPurple,
        title: Text(
          loc.selectLanguage,
          style: GoogleFonts.lato(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: padding),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset(
                'assets/language.png',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    Icon(Icons.translate, size: 60, color: primaryPurple),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              loc.selectLanguage,
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: padding / 2),
              child: Text(
                loc.languageDesc,
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[700]),
              ),
            ),
            const SizedBox(height: 40),
            ...languages.map(
              (lang) => LanguageTile(
                language: lang,
                isSelected: _selectedLanguage == lang.code,
                onTap: () async {
                  setState(() => _selectedLanguage = lang.code);
                  await languageProvider.setLanguage(lang.code);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Language changed to ${lang.name}')),
                  );
                },
                primaryPurple: primaryPurple,
                buildIcon: _buildLanguageIcon,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 15,
                ),
              ),
              child: Text(
                loc.continueBtn,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class LanguageTile extends StatelessWidget {
  final LanguageOption language;
  final bool isSelected;
  final VoidCallback onTap;
  final Color primaryPurple;
  final Widget Function(LanguageOption) buildIcon;

  const LanguageTile({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
    required this.primaryPurple,
    required this.buildIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            buildIcon(language),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    language.name,
                    style: GoogleFonts.lato(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    language.subtitle,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? primaryPurple : Colors.grey,
                  width: 2,
                ),
                color: isSelected ? primaryPurple : Colors.transparent,
              ),
              child: isSelected
                  ? const Center(
                      child: CircleAvatar(
                        radius: 4,
                        backgroundColor: Colors.white,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
