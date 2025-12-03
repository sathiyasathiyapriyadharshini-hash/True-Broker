import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);


  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('ta'),
    Locale('hi'),
    Locale('ml'),
    Locale('kn'),
    Locale('te'),
  ];


  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'select_language': 'Select Language',
      'language_desc': 'True Broker supports multiple languages to enhance your experience. Please select your preferred language to continue.',
      'continue': 'Continue',
      'profile': 'Profile',
      'logout': 'Logout',
      'yes': 'Yes',
      'no': 'No',
    },
    'ta': {
      'select_language': 'மொழி தேர்ந்தெடு',
      'language_desc': 'True Broker பல மொழிகளை ஆதரிக்கிறது. உங்கள் அனுபவத்தை மேம்படுத்த தயவுசெய்து விருப்பமான மொழியை தேர்ந்தெடுக்கவும்.',
      'continue': 'தொடரவும்',
      'profile': 'சுயவிவரம்',
      'logout': 'வெளியேறு',
      'yes': 'ஆம்',
      'no': 'இல்லை',
    },
    'hi': {
      'select_language': 'भाषा चुनें',
      'language_desc': 'True Broker कई भाषाओं का समर्थन करता है ताकि आपका अनुभव बेहतर हो। कृपया जारी रखने के लिए अपनी पसंदीदा भाषा चुनें।',
      'continue': 'जारी रखें',
      'profile': 'प्रोफ़ाइल',
      'logout': 'लॉग आउट',
      'yes': 'हाँ',
      'no': 'नहीं',
    },
    'ml': {
      'select_language': 'ഭാഷ തിരഞ്ഞെടുക്കുക',
      'language_desc': 'True Broker നിങ്ങളുടെ അനുഭവം മെച്ചപ്പെടുത്താൻ ഒന്നിലധികം ഭാഷകളെ പിന്തുണയ്ക്കുന്നു. ദയവായി തുടരാൻ നിങ്ങളുടെ ഇഷ്ട ഭാഷ തിരഞ്ഞെടുക്കുക.',
      'continue': 'തുടരുക',
      'profile': 'പ്രൊഫൈൽ',
      'logout': 'ലോഗൗട്ട്',
      'yes': 'അതെ',
      'no': 'ഇല്ല',
    },
    'kn': {
      'select_language': 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ',
      'language_desc': 'True Broker ನಿಮ್ಮ ಅನುಭವವನ್ನು ಸುಧಾರಿಸಲು ಬಹು ಭಾಷೆಗಳನ್ನು ಬೆಂಬಲಿಸುತ್ತದೆ. ದಯವಿಟ್ಟು ಮುಂದುವರೆಯಲು ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ.',
      'continue': 'ಮುಂದುವರಿಸಿ',
      'profile': 'ಪ್ರೊಫೈಲ್',
      'logout': 'ಲಾಗ್ಔಟ್',
      'yes': 'ಹೌದು',
      'no': 'ಇಲ್ಲ',
    },
    'te': {
      'select_language': 'భాష ఎంచుకోండి',
      'language_desc': 'True Broker మీ అనుభవాన్ని మెరుగుపరచడానికి బహుళ భాషలను సపోర్ట్ చేస్తుంది. దయచేసి కొనసాగించడానికి మీ ఇష్టమైన భాషను ఎంచుకోండి.',
      'continue': 'కొనసాగించండి',
      'profile': 'ప్రొఫైల్',
      'logout': 'లాగౌట్',
      'yes': 'అవును',
      'no': 'కాదు',
    },
  };

  String get selectLanguage => _get('select_language');
  String get languageDesc => _get('language_desc');
  String get continueBtn => _get('continue');
  String get profile => _get('profile');
  String get logout => _get('logout');
  String get yes => _get('yes');
  String get no => _get('no');

  String _get(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ta', 'hi', 'ml', 'kn', 'te'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_) => false;
}