// lib/home screen/home_page.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:speech_to_text/speech_recognition_result.dart';

import '../Add property/List property screen.dart';
import '../Listing page/My whish screen.dart';
import '../Listing page/WishlistManager.dart';
import '../Notification page/Notification view screen.dart';
import '../Profile page/profile view screen.dart';
import '../TBshorts/Reels screen.dart';
import '../chatbot file/chatbot screen.dart';
import '../Credit coin page/Purchase coins.dart';
import '../Message page/chat_list.dart';
import '../bottomnavigation bar/custom_bottom_navigation_bar.dart';
import '../location screen/location page.dart';
import 'Action Property Screen.dart';
import 'Detail screen.dart';
import 'categories screen.dart';
import 'filter screen.dart';

Color getTagColor(String tag) {
  switch (tag) {
    case "FOR SALE":
      return const Color(0xff1E8540);
    case "FOR RENT":
      return const Color(0xff64B5F6);
    case "FOR LEASE":
      return const Color(0xffFF9800);
    default:
      return Colors.grey;
  }
}

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeContent(),
    const CategoriesScreen(),
    const TBReelsFeed(),
    const MessageScreen(),
    const CreditCoinPlansPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const Homescreen()),
          (route) => false,
        );
        return false;
      },
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: _currentIndex == 2
            ? const SizedBox.shrink()
            : SmartBottomBar(
                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final FocusNode _focusNode = FocusNode();
  // Speech to Text Setup
  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _speechEnabled = false;
  final TextEditingController _searchController = TextEditingController();

  final List<String> _imageAssets = [
    'assets/banner_home.png',
    'assets/banner2.png',
    'assets/banner3.png',
  ];

  late PageController _pageController;
  int _currentPage = 0;
  late Timer _timer;
  final int _imageCount = 3;

  String _selectedAction = 'Buy';
  String propertyTag = "FOR SALE";

  final List<String> searchHints = const [
    'Near by land in Coimbatore...',
    'Search property by location...',
    'Find homes for rent...',
  ];
  int _currentHintIndex = 0;
  late Timer _hintTimer;

  String _selectedFeedback = '';

  // Theme-based colors (set inside build)
  late Color textColor;
  late Color primaryColor;
  late Color bgColor;
  late Color cardColor;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _initSpeech();

    _timer = Timer.periodic(const Duration(seconds: 2), (Timer timer) {
      int nextPage = _currentPage + 1;
      if (nextPage >= _imageCount) {
        nextPage = _imageCount;
      }

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });

    _hintTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      setState(() {
        _currentHintIndex = (_currentHintIndex + 1) % searchHints.length;
      });
    });
  }

  /// This has to happen only once per app session
  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }

  void _showSpeechDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            "Listening...",
            style: GoogleFonts.lato(
              fontWeight: FontWeight.bold,
              color: const Color(0xff742B88),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.mic, size: 50, color: Colors.red.shade700),
              const SizedBox(height: 10),
              Text(
                "Say your search query now...",
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  _stopListening();
                },
                child: Text(
                  "STOP",
                  style: GoogleFonts.lato(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Each time to start a speech recognition session
  void _startListening() async {
    _showSpeechDialog();
    await _speechToText.listen(onResult: _onSpeechResult);
    setState(() {});
  }

  /// Manually stop the active speech recognition session
  void _stopListening() async {
    await _speechToText.stop();

    try {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    } catch (e) {}

    setState(() {});
  }

  /// This is called every time a word is recognized during a currently active session
  void _onSpeechResult(SpeechRecognitionResult result) {
    _searchController.text = result.recognizedWords;

    if (result.finalResult) {
      _stopListening();
    }
  }

  void _showAndHideThankYouMessage() {
    // Use current cardColor (derived from theme) for snackBar background
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Thank you for your feedback!',
            style: GoogleFonts.lato(
              color: const Color(0xff742B88), // Violet text
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        backgroundColor: cardColor,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: const Color(0xff742B88).withOpacity(0.3),
            width: 1,
          ),
        ),
        elevation: 6,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.1,
          left: 20,
          right: 20,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    _hintTimer.cancel();
    _pageController.dispose();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String icon,
    required String label,
  }) {
    final size = MediaQuery.of(context).size;
    final bool isSelected = _selectedAction == label;
    const Color primaryPurple = Color(0xff742B88);

    const Color unselectedColor = Colors.white;
    const Color selectedTextColor = Colors.white;
    const Color unselectedTextColor = primaryPurple;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAction = label;
          // Change property tag based on selection
          switch (label) {
            case 'Buy':
              propertyTag = "FOR SALE";
              break;
            case 'Rent':
              propertyTag = "FOR RENT";
              break;
            case 'Lease':
              propertyTag = "FOR LEASE";
              break;
            
          }
        });

        // Navigate to ActionPropertyScreen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ActionPropertyScreen(actionType: label),
          ),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(
            icon,
            width: size.width * 0.15,
            height: size.height * 0.1,
          ),
          Container(
            width: size.width * 0.2,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.green : unselectedColor,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isSelected ? Colors.black : Colors.white,
              ),
            ),
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? selectedTextColor : unselectedTextColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard(BuildContext context) {
    // If already rated, hide the whole section
    if (_selectedFeedback.isNotEmpty) {
      return const SizedBox.shrink();
    }

    final size = MediaQuery.of(context).size;
    final TextStyle labelStyle = GoogleFonts.lato(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: textColor,
    );

    const Color primaryPurple = Color(0xff742B88);
    const double emojiSize = 32.0;

    void onRatingSelected(String label) {
      // 1. Hide feedback section
      setState(() {
        _selectedFeedback = label;
      });

      // 2. Show thank you popup
      _showAndHideThankYouMessage();
    }

    final bool disableOthers = _selectedFeedback.isNotEmpty;

    // Use local theme when needed
    final localTheme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.04,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Are you finding us helpful?',
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Your Feedback will help us to make',
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(
              fontSize: 14,
              color: textColor.withOpacity(0.85),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'TRUE BROKER',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: primaryPurple,
                ),
              ),
              Text(
                '   the Best',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(fontSize: 14, color: textColor),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            width: size.width * 0.9,
            decoration: BoxDecoration(
              color: localTheme.dividerColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _AnimatedRatingOption(
                  icon: Icons.sentiment_dissatisfied,
                  label: 'Poor',
                  primaryPurple: primaryPurple,
                  emojiSize: emojiSize,
                  labelStyle: labelStyle,
                  onSelect: onRatingSelected,
                  isDisabled: disableOthers,
                ),
                _AnimatedRatingOption(
                  icon: Icons.sentiment_neutral,
                  label: 'Okay',
                  primaryPurple: primaryPurple,
                  emojiSize: emojiSize,
                  labelStyle: labelStyle,
                  onSelect: onRatingSelected,
                  isDisabled: disableOthers,
                ),
                _AnimatedRatingOption(
                  icon: Icons.sentiment_satisfied,
                  label: 'Average',
                  primaryPurple: primaryPurple,
                  emojiSize: emojiSize,
                  labelStyle: labelStyle,
                  onSelect: onRatingSelected,
                  isDisabled: disableOthers,
                ),
                _AnimatedRatingOption(
                  icon: Icons.sentiment_very_satisfied,
                  label: 'Excellent',
                  primaryPurple: primaryPurple,
                  emojiSize: emojiSize,
                  labelStyle: labelStyle,
                  onSelect: onRatingSelected,
                  isDisabled: disableOthers,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;

    final theme = Theme.of(context);

    primaryColor = theme.primaryColor;
    textColor = theme.textTheme.bodyMedium?.color ?? Colors.white;
    cardColor = theme.cardColor;
    bgColor = theme.scaffoldBackgroundColor;

    int activeDotIndex = _currentPage % _imageCount;

    return Scaffold(
      drawerEnableOpenDragGesture: false,
      drawer: const filterscreen(),
      resizeToAvoidBottomInset: false,
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Column(
          children: [
            Text(
              "Welcome",
              style: GoogleFonts.lato(
                color: Colors.white, // ✅ ALWAYS WHITE
                fontSize: screenWidth * 0.040,
              ),
            ),
            Text(
              "Karthick",
              style: GoogleFonts.lato(
                color: Colors.white, // ✅ ALWAYS WHITE
                fontSize: screenWidth * 0.050,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        leading: Padding(
          padding: const EdgeInsets.all(2),
          child: IconButton(
            icon: Image.asset('assets/icons/view.png'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => profileviewscreen()),
              );
            },
          ),
        ),

        // 🔥 FORCE WHITE ICONS
        actions: [
          IconButton(
            icon: const Icon(Icons.location_on, color: Colors.white, size: 25),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LocationScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
              size: 25,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Notificationscreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 6, left: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(screenWidth * 0.02),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Find Your ",
                                        style: GoogleFonts.lato(
                                          fontSize: screenWidth * 0.045,
                                          fontWeight: FontWeight.bold,
                                          color: textColor,
                                        ),
                                      ),
                                      Image.asset(
                                        'assets/gif/location.gif',
                                        height: screenWidth * 0.09,
                                        width: screenWidth * 0.09,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "Dream Properties!",
                                    style: GoogleFonts.lato(
                                      fontSize: screenWidth * 0.045,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ListYourPropertyPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff1E8540),
                                padding: EdgeInsets.symmetric(
                                  horizontal: screenWidth * 0.03,
                                  vertical: screenHeight * 0.01,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Add Property",
                                    style: GoogleFonts.lato(
                                      fontSize: screenWidth * 0.035,
                                      color: cardColor,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(Icons.add, color: cardColor, size: 18),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 50,
                              clipBehavior: Clip.hardEdge,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: primaryColor,
                                  width: 1.4,
                                ),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _searchController,
                                      focusNode: _focusNode,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: screenWidth * 0.038,
                                      ),
                                      decoration: InputDecoration(
                                        hintText:
                                            searchHints[_currentHintIndex],
                                        hintStyle: GoogleFonts.lato(
                                          color: textColor.withOpacity(0.65),
                                          fontSize: screenWidth * 0.035,
                                        ),
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        disabledBorder: InputBorder.none,
                                        filled: true,
                                        fillColor: Colors.transparent,
                                        contentPadding: EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 5,
                                        ),
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      _speechToText.isListening
                                          ? Icons.mic
                                          : Icons.mic_none,
                                      color: _speechToText.isListening
                                          ? Colors.red
                                          : primaryColor,
                                      size: 26,
                                    ),
                                    onPressed: _speechEnabled
                                        ? _startListening
                                        : null,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                    ),
                                    child: Icon(
                                      Icons.search,
                                      size: 24,
                                      color: primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Builder(
                            builder: (context) => IconButton(
                              icon: Image.asset(
                                'assets/icons/vector.png',
                                color: primaryColor,
                                width: 24,
                                height: 24,
                              ),
                              onPressed: () {
                                Scaffold.of(context).openDrawer();
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'What are you looking for?',
                        style: GoogleFonts.lato(
                          fontSize: 17,
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: screenHeight * 0.18,
                        width: screenWidth * 0.9,
                        decoration: BoxDecoration(
                          color: const Color(0xff742B88),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildActionButton(
                              context,
                              icon: 'assets/icons/buy.png',
                              label: 'Buy',
                            ),
                            
                            _buildActionButton(
                              context,
                              icon: 'assets/icons/rent.png',
                              label: 'Rent',
                            ),
                            _buildActionButton(
                              context,
                              icon: 'assets/icons/rent.png',
                              label: 'Lease',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: SizedBox(
                    height: size.height * 0.20,
                    child: Column(
                      children: [
                        Expanded(
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: _imageCount + 1,
                            onPageChanged: (index) {
                              setState(() {
                                _currentPage = index;
                              });
                              if (index == _imageCount) {
                                Future.delayed(
                                  const Duration(milliseconds: 400),
                                  () {
                                    if (mounted) _pageController.jumpToPage(0);
                                  },
                                );
                              }
                            },
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  _imageAssets[index % _imageCount],
                                  fit: BoxFit.contain,
                                  width: screenWidth,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _imageCount,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 8,
                              width: activeDotIndex == index ? 24 : 8,
                              decoration: BoxDecoration(
                                color: activeDotIndex == index
                                    ? primaryColor
                                    : Colors.grey[400],
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(screenWidth * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "On going Projects for ${_selectedAction == 'Buy'
                            ? 'Sale'
                            : _selectedAction == 'Rent'
                            ? 'Rent'
                            : _selectedAction == 'Lease'
                            ? 'Lease'
                            : 'Sale'}",
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: screenHeight * 0.3,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            PropertyCard(
                              imageUrl: "assets/home2.jpg",
                              title: "Luxury Family Home",
                              location: "Coimbatore",
                              price: "₹3,00,000",
                              beds: 4,
                              baths: 4,
                              area: 3200,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                            const SizedBox(width: 16),
                            PropertyCard(
                              imageUrl: "assets/home3.png",
                              title: "Modern Apartment",
                              location: "Peelamedu",
                              price: "₹5,00,000",
                              beds: 3,
                              baths: 2,
                              area: 1350,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                            const SizedBox(width: 16),
                            PropertyCard(
                              imageUrl: "assets/home2.jpg",
                              title: "Premium Villa",
                              location: "RS Puram",
                              price: "₹8,00,000",
                              beds: 5,
                              baths: 6,
                              area: 4800,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 5),
                        child: Image.asset(
                          'assets/banner4.png',
                          width: screenWidth * 0.9,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20, top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Home Around you",
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: screenHeight * 0.3,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            PropertyCard(
                              imageUrl: "assets/home2.jpg",
                              title: "Luxury Family Home",
                              location: "Coimbatore",
                              price: "₹3,00,000",
                              beds: 4,
                              baths: 4,
                              area: 3200,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                            const SizedBox(width: 16),
                            PropertyCard(
                              imageUrl: "assets/home3.png",
                              title: "Modern Apartment",
                              location: "Peelamedu",
                              price: "₹5,00,000",
                              beds: 3,
                              baths: 2,
                              area: 1350,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                            const SizedBox(width: 16),
                            PropertyCard(
                              imageUrl: "assets/home2.jpg",
                              title: "Premium Villa",
                              location: "RS Puram",
                              price: "₹8,00,000",
                              beds: 5,
                              baths: 6,
                              area: 4800,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.06,
                    vertical: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Explore Popular Cities",
                        style: GoogleFonts.lato(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: textColor.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: screenWidth * 0.50,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _buildCityCircle(
                              "assets/dindigul.jpeg",
                              "Dindigul",
                            ),
                            SizedBox(width: screenWidth * 0.04),
                            _buildCityCircle("assets/madurai.png", "Madurai"),
                            SizedBox(width: screenWidth * 0.04),
                            _buildCityCircle(
                              "assets/thanjavur.png",
                              "Thanjavur",
                            ),
                            SizedBox(width: screenWidth * 0.04),
                            _buildCityCircle("assets/chennai.png", "Chennai"),
                            SizedBox(width: screenWidth * 0.04),
                            _buildCityCircle("assets/trichy.jpeg", "Trichy"),
                            SizedBox(width: screenWidth * 0.04),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20, top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Top Localities",
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: screenHeight * 0.3,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            PropertyCard(
                              imageUrl: "assets/home2.jpg",
                              title: "Luxury Family Home",
                              location: "Coimbatore",
                              price: "₹3,00,000",
                              beds: 4,
                              baths: 4,
                              area: 3200,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                            const SizedBox(width: 16),
                            PropertyCard(
                              imageUrl: "assets/home3.png",
                              title: "Modern Apartment",
                              location: "Peelamedu",
                              price: "₹5,00,000",
                              beds: 3,
                              baths: 2,
                              area: 1350,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                            const SizedBox(width: 16),
                            PropertyCard(
                              imageUrl: "assets/home2.jpg",
                              title: "Premium Villa",
                              location: "RS Puram",
                              price: "₹8,00,000",
                              beds: 5,
                              baths: 6,
                              area: 4800,
                              tag: propertyTag,
                              tagColor: getTagColor(propertyTag),
                              width: screenWidth * 0.7,
                              primaryColor: primaryColor,
                              cardColor: cardColor,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                _buildFeedbackCard(context),
                const SizedBox(height: 120),
              ],
            ),
          ),
          Positioned(
            bottom: 80,
            left: 230,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChatScreen()),
                );
              },
              child: Container(
                width: 150,
                height: 80,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                child: Image.asset(
                  'assets/gif/chatbot.gif',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCityCircle(String imagePath, String cityName) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          width: size.width * 0.35,
          height: size.width * 0.35,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          cityName,
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textColor.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}

// AnimatedRatingOption widget class
class _AnimatedRatingOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color primaryPurple;
  final double emojiSize;
  final TextStyle labelStyle;
  final Function(String) onSelect;
  final bool isDisabled;

  const _AnimatedRatingOption({
    required this.icon,
    required this.label,
    required this.primaryPurple,
    required this.emojiSize,
    required this.labelStyle,
    required this.onSelect,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : () => onSelect(label),
      child: Column(
        children: [
          Icon(
            icon,
            size: emojiSize,
            color: isDisabled ? Colors.grey : primaryPurple,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: labelStyle.copyWith(
              color: isDisabled ? Colors.grey : labelStyle.color,
            ),
          ),
        ],
      ),
    );
  }
}

// PropertyCard widget class
class PropertyCard extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String location;
  final String price;
  final int beds;
  final int baths;
  final int area;
  final String tag;
  final Color tagColor;
  final double width;
  final Color primaryColor; // color used for texts in card (as per Option A)
  final Color cardColor;

  const PropertyCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.location,
    required this.price,
    required this.beds,
    required this.baths,
    required this.area,
    required this.tag,
    required this.tagColor,
    required this.width,
    required this.primaryColor,
    required this.cardColor,
  });

  WishlistItem toWishlistItem() {
    return WishlistItem(title: title, price: price, image: imageUrl);
  }

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  bool _isLiked = false;
  final WishlistManager _manager = WishlistManager();
  late WishlistItem _item;

  @override
  void initState() {
    super.initState();
    _item = widget.toWishlistItem();
    _isLiked = _manager.isWishlisted(_item);
  }

  void _toggleLike() {
    if (_isLiked) {
      _manager.removeItem(_item);
    } else {
      _manager.addItem(_item);
    }

    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    const double cardBorderRadius = 12.0;
    final double horizontalPadding = screenWidth * 0.03;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PropertyDetailsScreen(),
          ),
        );
      },
      child: Container(
        width: widget.width,
        margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.015),
        decoration: BoxDecoration(
          color: widget.cardColor,
          borderRadius: BorderRadius.circular(cardBorderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(cardBorderRadius),
              child: Image.asset(
                widget.imageUrl,
                height: double.infinity,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: _toggleLike,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: widget.cardColor.withOpacity(0.95),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked ? Colors.red : Colors.grey[300],
                    size: 22,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: widget.tagColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.tag,
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: screenWidth * 0.025,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(
                  left: horizontalPadding,
                  right: horizontalPadding,
                  bottom: horizontalPadding,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 8.0,
                  ),
                  decoration: BoxDecoration(
                    color: widget.cardColor,
                    borderRadius: BorderRadius.circular(cardBorderRadius - 4),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: GoogleFonts.lato(
                          fontSize: screenWidth * 0.038,
                          fontWeight: FontWeight.bold,
                          color: widget.primaryColor, // Option A: primaryColor
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 12,
                            color:
                                widget.primaryColor, // Option A: primaryColor
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              widget.location,
                              style: GoogleFonts.lato(
                                fontSize: screenWidth * 0.028,
                                color: widget.primaryColor, // Option A
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.price,
                              style: GoogleFonts.lato(
                                fontSize: screenWidth * 0.035,
                                color: const Color(0xff1E8540),
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          InfoIcon(
                            assetPath: "assets/icons/bed.png",
                            text: "${widget.beds}",
                            primaryColor: widget.primaryColor,
                          ),
                          SizedBox(width: screenWidth * 0.02),
                          InfoIcon(
                            assetPath: "assets/icons/bath.png",
                            text: "${widget.baths}",
                            primaryColor: widget.primaryColor,
                          ),
                          SizedBox(width: screenWidth * 0.02),
                          InfoIcon(
                            assetPath: "assets/icons/sqft.png",
                            text: "${widget.area}",
                            primaryColor: widget.primaryColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// InfoIcon widget class
class InfoIcon extends StatelessWidget {
  final String assetPath;
  final String text;
  final Color primaryColor;

  const InfoIcon({
    super.key,
    required this.assetPath,
    required this.text,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Image.asset(assetPath, width: 16, height: 16, color: primaryColor),
        const SizedBox(width: 4),
        Text(text, style: GoogleFonts.lato(fontSize: 11, color: primaryColor)),
      ],
    );
  }
}
