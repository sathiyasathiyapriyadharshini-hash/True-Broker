import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:share_plus/share_plus.dart'; // Added import

import '../Listing page/WishlistManager.dart';
import '../Message page/chat_screen.dart';

const Color kPrimaryColor = Color(0xFF742B88);

class PropertyDetailsScreen extends StatefulWidget {
  const PropertyDetailsScreen({super.key});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  bool _showRatingsDetail = false;
  bool _isWishlisted = false;

  // REMOVED: int _currentImageIndex = 0; // Replaced by _currentPage

  final String youtubeUrl = "https://www.youtube.com/watch?v=klXh81p95CE";
  final bool _isAvailable = true;

  late YoutubePlayerController _controller;

  final WishlistManager _wishlistManager = WishlistManager();
  late final WishlistItem _thisProperty;

  // --- NEW STATE FOR THE IMAGE SLIDER ---
  late PageController _pageController;
  late List<String> _imageAssets;
  late int _imageCount;
  int _currentPage = 0;
  // -------------------------------------


  @override
  void initState() {
    super.initState();

    _thisProperty = _wishlistManager.propertyItem;

    _isWishlisted = _wishlistManager.isWishlisted(_thisProperty);

    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(youtubeUrl)!,
      flags: const YoutubePlayerFlags(autoPlay: false),
    );

    // --- INITIALIZE NEW IMAGE SLIDER STATE ---
    _imageAssets = imagePaths;
    _imageCount = _imageAssets.length;
    _pageController = PageController(initialPage: 0);
    // -----------------------------------------
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose(); // DISPOSE PageController
    super.dispose();
  }

  // NOTE: This existing list will now be assigned to _imageAssets
  final List<String> imagePaths = [
    "assets/icons/image.png",
    "assets/home.jpg",
    "assets/home image.png",
    "assets/icons/image.png",
    "assets/home.jpg",
    "assets/icons/image.png",
    "assets/home image.png"
  ];

  final List<Map<String, dynamic>> _reviews = [
    {
      'avatar': 'assets/home.jpg',
      'name': "Jennifer Rose",
      'review':
      "Absolutely loved this property! The location is perfect and the house has everything we were looking for. The agent was very helpful throughout the entire process. The kitchen is amazing and the backyard is perfect for summer gatherings. Thanks again!",
      'rating': 5,
      'time': "5m ago",
      'expanded': false,
    },
    {
      'avatar': 'assets/home image.png',
      'name': "Kelly Rihana",
      'review':
      "Great house overall. The kitchen is amazing and the backyard is perfect for summer gatherings. The only downside was the street noise during weekends, but that's to be expected in this neighborhood. We're very happy with our purchase.",
      'rating': 4,
      'time': "9m ago",
      'expanded': false,
    },
    {
      'avatar': 'assets/home.jpg',
      'name': "Jack Rose",
      'review':
      "Absolutely loved this property! The location is perfect and the house has everything we were looking for. The agent was very helpful throughout the entire process. The kitchen is amazing and the backyard is perfect for summer gatherings. Thanks again!",
      'rating': 5,
      'time': "20m ago",
      'expanded': false,
    },
  ];

  final Map<int, double> _ratingBreakdown = {
    5: 80,
    4: 12,
    3: 5,
    2: 3,
    1: 0,
  };
  final double _averageRating = 4.9;
  final int _totalRatings = 83;

  void _showReviewDialog(BuildContext context, double fontSize) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color dialogColor = Theme.of(context).dialogBackgroundColor;
    final Color bodyTextColor = Theme.of(context).textTheme.bodyMedium?.color ?? (isDarkMode ? Colors.white : Colors.black87);
    final Color hintColor = Theme.of(context).hintColor;

    final TextEditingController reviewController = TextEditingController();
    int selectedRating = 0;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            backgroundColor: dialogColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            contentPadding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
            actionsPadding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            title: Text(
              "Write a Review",
              style: GoogleFonts.lato(
                fontSize: fontSize * 1.1,
                fontWeight: FontWeight.w600,
                color: bodyTextColor,
              ),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                          (index) => IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () {
                          setState(() {
                            selectedRating = index + 1;
                          });
                        },
                        icon: Icon(
                          Icons.star,
                          size: 30,
                          color: index < selectedRating ? Colors.orange : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: reviewController,
                    maxLines: 5,
                    style: TextStyle(color: bodyTextColor),
                    decoration: InputDecoration(
                      hintText: "Write your review...",
                      hintStyle: GoogleFonts.lato(fontSize: fontSize, color: hintColor),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel", style: GoogleFonts.lato(color: hintColor)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  String reviewText = reviewController.text.trim();
                  if (reviewText.isNotEmpty && selectedRating > 0) {
                    setState(() {
                      _reviews.insert(0, {
                        'avatar': null,
                        'name': "Anonymous",
                        'review': reviewText,
                        'rating': selectedRating,
                        'time': "Just now",
                        'expanded': false,
                      });
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Review submitted!")),
                    );
                  }
                },
                child: Text("Submit", style: GoogleFonts.lato(color: Colors.white)),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSPRealEstateDialog(BuildContext context, double fontSize) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color dialogColor = Theme.of(context).dialogBackgroundColor;
    final Color bodyTextColor = Theme.of(context).textTheme.bodyMedium?.color ?? (isDarkMode ? Colors.white : Colors.black87);
    final Color secondaryTextColor = Theme.of(context).textTheme.bodySmall?.color ?? (isDarkMode ? Colors.white70 : Colors.black54);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        backgroundColor: dialogColor,
        contentPadding: const EdgeInsets.all(0),
        content: Container(
          width: 330,
          padding: const EdgeInsets.all(0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.orange, width: 2),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Icon(Icons.diamond, size: 22, color: Colors.orange),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      "50 coins",
                      style: GoogleFonts.lato(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                        fontSize: fontSize,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "SP REAL ESTATE",
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.w700,
                  fontSize: fontSize + 2.5,
                  color: Color(0xFF742B88),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "Modern Luxury House In Coimbatore",
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize,
                  color: bodyTextColor,
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: [
                    _spRow("Mobile", "+91 90xxxxxx44", bodyTextColor, secondaryTextColor),
                    _spRow("Property Size", "1,850 sq.ft.", bodyTextColor, secondaryTextColor),
                    _spRow("Property Price", "₹4,50,000", bodyTextColor, secondaryTextColor),
                    _spRow("Product Code", "PROP12345", bodyTextColor, secondaryTextColor),
                    _spRow("Listing Date", "2023-11-29", bodyTextColor, secondaryTextColor),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E8540),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    icon: Icon(Icons.call, color: Colors.white, size: 22),
                    label: Text(
                      "Get Contact",
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: fontSize,
                      ),
                    ),
                    onPressed: () {
                      // Add functionality to get contact
                      _makePhoneCall();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.only(bottom: 12, top: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.place, color: Color(0xFF742B88), size: 20),
                    const SizedBox(width: 3),
                    Text(
                      "Irugur, Coimbatore",
                      style: GoogleFonts.lato(
                          color: bodyTextColor,
                          fontWeight: FontWeight.w500,
                          fontSize: fontSize * 0.96),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Close",
                style: GoogleFonts.lato(color: Color(0xFF742B88), fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Function to make phone call
  Future<void> _makePhoneCall() async {
    const String phoneNumber = "+9190xxxxxx44";
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not launch phone app'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error making call: $e'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Widget _spRow(String label, String val, Color valueColor, Color secondaryTextColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        children: [
          Expanded(
            flex: 7,
            child: Text(
              label,
              style: GoogleFonts.lato(
                fontWeight: FontWeight.w700,
                color: Color(0xFF742B88),
                fontSize: 13.6,
              ),
            ),
          ),
          const Text(" : ", style: TextStyle(fontSize: 15, color: Colors.black54)),
          Expanded(
            flex: 13,
            child: Text(
              val,
              style: GoogleFonts.lato(
                color: valueColor,
                fontWeight: FontWeight.w500,
                fontSize: 13.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color cardColor = Theme.of(context).cardColor;
    final Color bodyTextColor = Theme.of(context).textTheme.bodyMedium?.color ?? (isDarkMode ? Colors.white : Colors.black87);
    final Color secondaryTextColor = Theme.of(context).textTheme.bodySmall?.color ?? (isDarkMode ? Colors.white70 : Colors.black54);
    final Color iconColor = Theme.of(context).iconTheme.color ?? kPrimaryColor;

    final size = MediaQuery.of(context).size;
    final double titleFont = size.width * 0.050;
    final double bodyFont = size.width * 0.038;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Details',
          style: GoogleFonts.lato(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: titleFont,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(size.width * 0.045),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- START OF INSERTED/MODIFIED IMAGE SLIDER CODE ---
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: SizedBox(
                height: size.height * 0.26, // Matched height of old slider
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
                            Future.delayed(const Duration(milliseconds: 400), () {
                              if (mounted) _pageController.jumpToPage(0);
                            });
                          }
                        },
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Stack(
                              children: [
                                Image.asset(
                                  _imageAssets[index % _imageCount],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                                // Re-inserting the existing Positioned widget for Wishlist/Share
                                Positioned(
                                  right: 15,
                                  top: 15,
                                  child: Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _isWishlisted = !_isWishlisted;
                                            if (_isWishlisted) {
                                              _wishlistManager.addItem(_thisProperty);
                                            } else {
                                              _wishlistManager.removeItem(_thisProperty);
                                            }
                                          });
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                _isWishlisted
                                                    ? "Added to Wishlist "
                                                    : "Removed from Wishlist ",
                                              ),
                                              duration: const Duration(seconds: 1),
                                            ),
                                          );
                                        },
                                        child: Container(
                                          width: 35,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: cardColor,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Color(0xff742B88),
                                              width: 1,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black26,
                                                blurRadius: 4,
                                                spreadRadius: 1,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Icon(
                                            _isWishlisted ? Icons.favorite : Icons.favorite_border,
                                            color: _isWishlisted ? Colors.red : Color(0xff742B88),
                                            size: 24,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      GestureDetector(
                                        onTap: () async {
                                          // Prepare property details for sharing
                                          final String propertyDetails = '''
🏠 *Modern Luxury House in Coimbatore*

*Property Details:*
• Type: House
• Bedrooms: 3
• Bathrooms: 2
• Area: 1,850 sq.ft.
• Year Built: 2015
• Price: ₹4,50,000 (Negotiable)
• Parking: 2 Garage
• Status: Available

*Key Features:*
• Recently renovated with high-end finishes
• Open floor plan perfect for entertaining
• Gourmet kitchen with stainless steel appliances
• Spacious master suite with walk-in closet
• Private backyard oasis
• Smart home technology

*Amenities:*
High-speed Internet, Gym, Washer/Dryer, Fireplace, 
Air Conditioning, Central Heating, Garage, Swimming Pool

*Rating:* ⭐ 4.9/5 (83 reviews)

Check out this amazing property! 🏡
''';

                                          try {
                                            await Share.share(
                                              propertyDetails,
                                              subject: 'Modern Luxury House in Coimbatore - ₹4,50,000',
                                            );
                                          } catch (e) {
                                            if (mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('Error sharing: $e'),
                                                  duration: const Duration(seconds: 2),
                                                ),
                                              );
                                            }
                                          }
                                        },
                                        child: Container(
                                          width: 35,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: cardColor,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Color(0xff742B88),
                                              width: 1,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black26,
                                                blurRadius: 4,
                                                spreadRadius: 1,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: const Icon(
                                            Icons.share,
                                            color: Color(0xff742B88),
                                            size: 24,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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
                          width: _currentPage % _imageCount == index ? 24 : 8,
                          decoration: BoxDecoration(
                            color: _currentPage % _imageCount == index ? kPrimaryColor : Colors.grey[400],
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // --- END OF INSERTED/MODIFIED IMAGE SLIDER CODE ---

            const SizedBox(height: 18),

            Row(
              children: [
                Text(
                  "₹4,50,000",
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryColor,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  "₹4,90,000",
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 7),
                Text(
                  "(Negotiable)",
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    color: Colors.green,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isAvailable ? Colors.green : Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isAvailable ? "Available" : "Sold Out",
                      style: GoogleFonts.lato(
                        fontSize: 12,
                        color: _isAvailable ? kPrimaryColor : Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _iconDetail("assets/icons/property.png", "Property Type", "House", bodyTextColor, secondaryTextColor),
                _iconDetail("assets/icons/bed.png", "Bedrooms", "3", bodyTextColor, secondaryTextColor),
                _iconDetail("assets/icons/bath.png", "Bathrooms", "2", bodyTextColor, secondaryTextColor),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _iconDetail("assets/icons/sqfte.png", "Area", "1,850 sq.ft.", bodyTextColor, secondaryTextColor),
                _iconDetail("assets/icons/calender.png", "Year Built", "2015", bodyTextColor, secondaryTextColor),
                _iconDetail("assets/icons/parking.png", "Parking", "2 Garage", bodyTextColor, secondaryTextColor),
              ],
            ),
            const SizedBox(height: 22),

            Text(
              "Description",
              style: GoogleFonts.lato(
                fontSize: titleFont * 0.92,
                fontWeight: FontWeight.w600,
                color: kPrimaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "This stunning modern house in the heart of Manhattan offers the perfect blend of luxury and comfort. Recently renovated with high-end finishes, this property features an open floor plan that's perfect for entertaining.\n\n"
                  "The gourmet kitchen boasts stainless steel appliances, quartz countertops, and custom cabinetry. The spacious master suite includes a walk-in closet and spa-like bathroom with dual vanities and a soaking tub.\n"
                  "The truebroker is an your dream house",
              style: GoogleFonts.lato(
                fontSize: bodyFont,
                height: 1.4,
                color: bodyTextColor,
              ),
            ),
            const SizedBox(height: 13),

            Text(
              "Amenities",
              style: GoogleFonts.lato(
                fontSize: titleFont * 0.92,
                fontWeight: FontWeight.w600,
                color: kPrimaryColor,
              ),
            ),
            const SizedBox(height: 7),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                childAspectRatio: 3.6,
                mainAxisSpacing: 6,
                crossAxisSpacing: 10,
                children: [
                  _amenityIcon("assets/icons/internet.png", "High-speed Internet", bodyTextColor),
                  _amenityIcon("assets/icons/gym.png", "Gym", bodyTextColor),
                  _amenityIcon("assets/icons/dryer.png", "Washer/Dryer", bodyTextColor),
                  _amenityIcon("assets/icons/fire.png", "Fireplace", bodyTextColor),
                  _amenityIcon("assets/icons/air conditioning.png", "Air Conditioning", bodyTextColor),
                  _amenityIcon("assets/icons/cold.png", "Central Heating", bodyTextColor),
                  _amenityIcon("assets/icons/garage.png", "Garage", bodyTextColor),
                  _amenityIcon("assets/icons/spool.png", "Swimming Pool", bodyTextColor),
                ],
              ),
            ),
            const SizedBox(height: 18),

            Text(
              "Features",
              style: GoogleFonts.lato(
                fontSize: titleFont * 0.92,
                fontWeight: FontWeight.w600,
                color: kPrimaryColor,
              ),
            ),
            const SizedBox(height: 6),
            _featureItem("Recently renovated with high-end finishes", bodyTextColor),
            _featureItem("Open floor plan perfect for entertaining", bodyTextColor),
            _featureItem("Gourmet kitchen with stainless steel appliances", bodyTextColor),
            _featureItem("Hardwood floors throughout", bodyTextColor),
            _featureItem("Spacious master suite with walk-in closet", bodyTextColor),
            _featureItem("Private backyard oasis", bodyTextColor),
            _featureItem("Energy efficient windows and appliances", bodyTextColor),
            _featureItem("Smart home technology", bodyTextColor),
            const SizedBox(height: 16),

            Text("Location",
                style: GoogleFonts.lato(
                    fontSize: 18, fontWeight: FontWeight.bold,color: Color(0xff742B88))),
            const SizedBox(height: 8),
            InkWell(
              onTap: () async {
                final Uri mapUri = Uri.parse(
                    "https://www.google.com/maps/search/?api=1&query=Coimbatore");
                if (await canLaunchUrl(mapUri)) {
                  await launchUrl(mapUri);
                }
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset("assets/icons/image.png", fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),

            Text("Video",
                style: GoogleFonts.lato(
                    fontSize: 18, fontWeight: FontWeight.bold,color: Color(0xff742B88))),
            const SizedBox(height: 8),
            YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Reviews",
                  style: GoogleFonts.lato(
                    fontSize: titleFont * 0.92,
                    fontWeight: FontWeight.w600,
                    color:  Color(0xff742B88),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _showRatingsDetail
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: iconColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _showRatingsDetail = !_showRatingsDetail;
                    });
                  },
                ),
              ],
            ),

            if (_showRatingsDetail) ...[
              Row(
                children: [
                  Text(
                    _averageRating.toStringAsFixed(1),
                    style: GoogleFonts.lato(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: bodyTextColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: List.generate(
                          5,
                              (index) => Icon(Icons.star,
                              color: Colors.orange, size: 20),
                        ),
                      ),
                      Text("$_totalRatings ratings",
                          style: GoogleFonts.lato(
                              fontSize: bodyFont, color: secondaryTextColor)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                children: _ratingBreakdown.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      children: [
                        Text("${entry.key} ★",
                            style: GoogleFonts.lato(fontSize: bodyFont, color: bodyTextColor)),
                        const SizedBox(width: 6),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: entry.value / 100,
                            backgroundColor: isDarkMode ? Colors.grey[700] : Colors.grey[300],
                            color: Colors.green,
                            minHeight: 7,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text("${entry.value.toInt()}%",
                            style: GoogleFonts.lato(fontSize: bodyFont, color: bodyTextColor)),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
            ],

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${_reviews.length} Reviews",
                  style: GoogleFonts.lato(
                    fontSize: bodyFont * 0.9,
                    color: secondaryTextColor,
                  ),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: kPrimaryColor,
                  ),
                  onPressed: () => _showReviewDialog(context, bodyFont),
                  label: Text(
                    "WRITE A REVIEW",
                    style: GoogleFonts.lato(
                      fontSize: bodyFont * 0.9,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  icon: const Icon(Icons.edit, size: 16),
                ),
              ],
            ),
            const SizedBox(height: 7),
            ..._reviews.asMap().entries.map((entry) {
              int idx = entry.key;
              Map<String, dynamic> r = entry.value;
              return _reviewTile(r, bodyFont, () {
                setState(() {
                  _reviews[idx]['expanded'] = !_reviews[idx]['expanded'];
                });
              }, bodyTextColor, secondaryTextColor);
            }),
            const SizedBox(height: 10),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        color: cardColor,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: kPrimaryColor,
                  side: BorderSide(color: kPrimaryColor, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(36),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChatDetailScreen(),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    "Send Message",
                    style: GoogleFonts.lato(
                      fontSize: size.width * 0.042,
                      fontWeight: FontWeight.w500,
                      color: kPrimaryColor,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E8540),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(36),
                  ),
                ),
                onPressed: () => _showSPRealEstateDialog(context, bodyFont),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.phone, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        "Call Now",
                        style: GoogleFonts.lato(
                          fontSize: size.width * 0.042,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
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

Widget _iconDetail(String assetPath, String label, String value, Color valueColor, Color labelColor) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          assetPath,
          width: 22,
          height: 22,
          color: kPrimaryColor,
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 10.6,
            color: labelColor,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.lato(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    ),
  );
}

class _amenityIcon extends StatelessWidget {
  final String assetPath;
  final String text;
  final Color textColor;

  const _amenityIcon(this.assetPath, this.text, this.textColor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          assetPath,
          width: 30,   // Increased icon size
          height: 30,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.lato(
              fontSize: 13,               // Bigger text
              fontWeight: FontWeight.w400, // Weight 400
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }
}


Widget _featureItem(String text, Color textColor) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2.7),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6),
          child: Icon(Icons.circle, color: kPrimaryColor, size: 8),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.lato(fontSize: 13.5, color: textColor),
          ),
        ),
      ],
    ),
  );
}

Widget _reviewTile(
    Map<String, dynamic> review,
    double fontSize,
    VoidCallback toggleExpanded,
    Color bodyTextColor,
    Color secondaryTextColor,
    ) {
  final bool expanded = review['expanded'] as bool;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage:
              review['avatar'] != null ? AssetImage(review['avatar']) : null,
              backgroundColor: Colors.grey.shade300,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          review['name'],
                          style: GoogleFonts.lato(
                            fontWeight: FontWeight.w600,
                            fontSize: fontSize + 1,
                            color: bodyTextColor,
                          ),
                        ),
                      ),
                      Text(
                        review['time'],
                        style: GoogleFonts.lato(
                          fontSize: fontSize * 0.90,
                          color: secondaryTextColor,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          expanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: kPrimaryColor,
                        ),
                        onPressed: toggleExpanded,
                      ),
                    ],
                  ),
                  Row(
                    children: List.generate(
                      5,
                          (index) => Icon(
                        Icons.star,
                        size: 15.5,
                        color: index < review['rating'] ? Colors.orange : Colors.grey[300],
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  AnimatedCrossFade(
                    firstChild: Text(
                      review['review'],
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.lato(
                        fontSize: fontSize,
                        color: bodyTextColor,
                        height: 1.35,
                      ),
                    ),
                    secondChild: Text(
                      review['review'],
                      style: GoogleFonts.lato(
                        fontSize: fontSize,
                        color: bodyTextColor,
                        height: 1.35,
                      ),
                    ),
                    crossFadeState: expanded
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 200),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}