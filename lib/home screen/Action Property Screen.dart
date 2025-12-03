import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Add property/List property screen.dart';
import '../home screen/filter screen.dart';

class ActionPropertyScreen extends StatefulWidget {
  final String actionType; // Buy, Sell, Rent, Lease

  const ActionPropertyScreen({super.key, required this.actionType});

  @override
  State<ActionPropertyScreen> createState() => _ActionPropertyScreenState();
}

class _ActionPropertyScreenState extends State<ActionPropertyScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  // For animated search hints (matching Home Screen)
  final List<String> searchHints = const [
    'Near by land in Coimbatore...',
    'Search property by location...',
    'Find homes for rent...',
  ];

  int _currentHintIndex = 0;
  late Timer _hintTimer;

  @override
  void initState() {
    super.initState();

    _hintTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() {
        _currentHintIndex = (_currentHintIndex + 1) % searchHints.length;
      });
    });
  }

  @override
  void dispose() {
    _hintTimer.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;

    const Color primaryColor = Color(0xff742B88);
    const Color textColor = Colors.black;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          "${widget.actionType} Properties",
          style: GoogleFonts.lato(color: Colors.white),
        ),
      ),

      drawer: const filterscreen(),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TOP HEADER SECTION
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Find Your",
                          style: GoogleFonts.lato(
                            fontSize: screenWidth * 0.045,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${widget.actionType} Property",
                          style: GoogleFonts.lato(
                            fontSize: screenWidth * 0.045,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ADD PROPERTY BUTTON
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ListYourPropertyPage(),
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
                      children: [
                        Text(
                          "Add Property",
                          style: GoogleFonts.lato(
                            fontSize: screenWidth * 0.035,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.add, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // SEARCH BAR (EXACT HOME UI)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                      decoration: BoxDecoration(
                        border: Border.all(color: primaryColor),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              focusNode: _focusNode,
                              maxLines: 6,
                              minLines: 1,
                              style: TextStyle(
                                color: textColor,
                                fontSize: screenWidth * 0.04,
                              ),
                              decoration: InputDecoration(
                                hintText: searchHints[_currentHintIndex],
                                hintStyle: GoogleFonts.lato(
                                  color: Colors.black,
                                  fontSize: screenWidth * 0.03,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: screenHeight * 0.01,
                                  horizontal: 15,
                                ),
                              ),
                            ),
                          ),

                          // MIC BUTTON (STATIC NO STT HERE)
                          IconButton(
                            icon: Image.asset(
                              'assets/icons/micbutton.png',
                              width: 20,
                              height: 24,
                              color: primaryColor,
                            ),
                            onPressed: () {},
                          ),

                          // SEARCH ICON
                          GestureDetector(
                            onTap: () => _focusNode.requestFocus(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Image.asset(
                                'assets/icons/search.png',
                                width: 20,
                                height: 24,
                              ),
                            ),
                          ),

                          const SizedBox(width: 4),
                        ],
                      ),
                    ),
                  ),

                  // FILTER ICON
                  Builder(
                    builder: (context) => IconButton(
                      icon: Image.asset(
                        'assets/icons/vector.png',
                        width: 24,
                        height: 24,
                        color: primaryColor,
                      ),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // AVAILABLE PROPERTIES TITLE
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Available Properties",
                style: GoogleFonts.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // STATIC PROPERTY LIST
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 120,
                          decoration: BoxDecoration(
                            image: const DecorationImage(
                              image: AssetImage("assets/home.jpg"),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "${widget.actionType} Property ${index + 1}",
                            style: GoogleFonts.lato(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
