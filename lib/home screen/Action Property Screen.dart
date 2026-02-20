import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../Add property/List property screen.dart';
import '../home screen/filter screen.dart';

class ActionPropertyScreen extends StatefulWidget {
  final String actionType;

  const ActionPropertyScreen({super.key, required this.actionType});

  @override
  State<ActionPropertyScreen> createState() => _ActionPropertyScreenState();
}

class _ActionPropertyScreenState extends State<ActionPropertyScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late stt.SpeechToText _speechToText;
  bool _speechEnabled = false;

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
    _initSpeech();

    _hintTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() {
        _currentHintIndex = (_currentHintIndex + 1) % searchHints.length;
      });
    });
  }

  void _initSpeech() async {
    _speechToText = stt.SpeechToText();
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }

  void _startListening() async {
    if (_speechEnabled) {
      await _speechToText.listen(
        onResult: (result) {
          setState(() {
            _searchController.text = result.recognizedWords;
          });
        },
      );
    }
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }

  @override
  void dispose() {
    _hintTimer.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    if (_speechToText.isListening) _speechToText.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    final primaryColor = theme.primaryColor;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;
    final cardColor = theme.cardColor; // ⭐ SAME AS HOME SCREEN

    return Scaffold(
      drawerEnableOpenDragGesture: false,
      drawer: const filterscreen(),
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          "${widget.actionType} Properties",
          style: GoogleFonts.lato(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // BODY
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER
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
                            fontSize: size.width * 0.045,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        Text(
                          "${widget.actionType} Property",
                          style: GoogleFonts.lato(
                            fontSize: size.width * 0.045,
                            fontWeight: FontWeight.bold,
                            color: textColor,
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
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Add Property",
                          style: GoogleFonts.lato(
                            fontSize: size.width * 0.035,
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

            // ⭐ SEARCH BAR — EXACT HOME SCREEN UI
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: primaryColor, width: 1.4),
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
                                fontSize: size.width * 0.038,
                              ),
                              decoration: InputDecoration(
                                hintText: searchHints[_currentHintIndex],
                                hintStyle: GoogleFonts.lato(
                                  color: textColor.withOpacity(0.65),
                                  fontSize: size.width * 0.035,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),

                          // MIC BUTTON
                          IconButton(
                            icon: Icon(
                              _speechToText.isListening
                                  ? Icons.mic
                                  : Icons.mic_none,
                              color: _speechToText.isListening
                                  ? Colors.red
                                  : primaryColor,
                            ),
                            onPressed: () {
                              _speechToText.isListening
                                  ? _stopListening()
                                  : _startListening();
                            },
                          ),

                          Icon(Icons.search, color: primaryColor, size: 24),
                        ],
                      ),
                    ),
                  ),

                  // FILTER BUTTON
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

            // TITLE
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Available Properties",
                style: GoogleFonts.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),

            // ⭐ LIST VIEW WITH DARK MODE FIX
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cardColor, // ⭐ DARK MODE COMPATIBLE
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.10),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            "assets/home.jpg",
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 10),

                        // TEXT
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${widget.actionType} Property ${index + 1}",
                                style: GoogleFonts.lato(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Sample description for property ${index + 1}",
                                style: GoogleFonts.lato(
                                  fontSize: 13,
                                  color: textColor.withOpacity(0.8),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
