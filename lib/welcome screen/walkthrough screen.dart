import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../login screen/login intro.dart';


class Walkthrough extends StatefulWidget {
  const Walkthrough({super.key});

  @override
  State<Walkthrough> createState() => _WalkthroughState();
}

class _WalkthroughState extends State<Walkthrough> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = [
    OnboardingPage(
      image: 'assets/walkthrough1_img.png',
      title: 'Find Your Dream Home',
      description:
      'Browse thousands of properties with detailed filters to find your perfect match.',
      titleColor: Color(0xff742B88) ,
    ),
    OnboardingPage(
      image: 'assets/walkthrough2_img.png',
      title: 'List Properties Easily',
      description:
      'Showcase your property with photos, virtual tours, and detailed descriptions.',
      titleColor: Color(0xff742B88),
    ),
    OnboardingPage(
      image: 'assets/walkthrough3_img.png',
      title: 'Verified Listings',
      description:
      'All properties are personally verified by our team for authenticity.',
      titleColor: Color(0xff742B88),
    ),
  ];

  void _goToNextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final primaryColor = Theme.of(context).primaryColor;
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final hintColor = Theme.of(context).hintColor;
    final iconColor = Theme.of(context).iconTheme.color;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) => _pages[index],
          ),

          Positioned(
            bottom: screenHeight * 0.15,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                    (index) => Container(
                  margin: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.01),
                  width: screenWidth * 0.02,
                  height: screenWidth * 0.02,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    color: _currentPage == index ? primaryColor : hintColor.withOpacity(0.5),
                  ),
                ),
              ),
            ),
          ),


          Positioned(
            bottom: screenHeight * 0.05,
            left: 0,
            right: 0,
            child: Center(
                child: Container(
                  width: screenWidth * 0.8,
                  constraints: BoxConstraints(
                    minHeight: screenHeight * 0.06,
                    maxWidth: screenWidth * 0.9,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextButton(
                    onPressed: _goToNextPage,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.05,
                        vertical: screenHeight * 0.015,
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _currentPage == _pages.length - 1
                            ? 'Continue To Login'
                            : 'Next',
                        style: GoogleFonts.lato(
                          color: Colors.white,
                          fontSize: isSmallScreen ? 14 : 16,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                      ),
                    ),
                  ),
                )
            ),
          ),


          if (_currentPage == 0)
            Positioned(
              top: MediaQuery.of(context).padding.top + 20,
              right: screenWidth * 0.05,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: hintColor.withOpacity(0.5),
                    width: 0.5,
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.03,
                  vertical: screenHeight * 0.005,
                ),
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'SKIP >',
                    style: GoogleFonts.lato(
                        color: primaryColor,
                        fontSize: isSmallScreen ? 14 : 16,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
            ),


          if (_currentPage > 0)
            Positioned(
              top: MediaQuery.of(context).padding.top + 20,
              left: screenWidth * 0.05,
              child: IconButton(
                onPressed: () {
                  _pageController.previousPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: iconColor,
                  size: isSmallScreen ? 24 : 28,
                ),
                splashRadius: 20,
              ),
            ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final Color? titleColor;

  OnboardingPage({
    required this.image,
    required this.title,
    required this.description,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {

    final hintColor = Theme.of(context).hintColor;
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 600;
    final isPortrait = screenHeight > screenWidth;

    return Container(
      color: scaffoldBackgroundColor,
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: isPortrait
                ? screenHeight * 0.45
                : screenHeight * 0.6,
            width: isPortrait
                ? screenWidth * 0.8
                : screenWidth * 0.5,
            child: Image.asset(
              image,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(height: screenHeight * 0.03),

          Text(
            title,
            style: GoogleFonts.lato(
              fontSize: isSmallScreen ? 22 : 28,
              fontWeight: FontWeight.bold,
              color: titleColor ?? Theme.of(context).textTheme.bodyLarge?.color,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: screenHeight * 0.02),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen
                  ? screenWidth * 0.05
                  : screenWidth * 0.1,
            ),
            child: Text(
              description,
              style: GoogleFonts.lato(
                fontSize: isSmallScreen ? 12 : 14,
                color: hintColor,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}