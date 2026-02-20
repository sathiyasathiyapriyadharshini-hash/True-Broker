import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Detail screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> categories = [
    {"title": "House", "icon": "assets/icons/house.png"},
    {"title": "Land", "icon": "assets/icons/land.png"},
    {"title": "Villaz", "icon": "assets/icons/villa.png"},
    {"title": "Commercial Land", "icon": "assets/icons/cland.png"},
    {"title": "Shop", "icon": "assets/icons/shop.png"},
    {"title": "Office", "icon": "assets/icons/coffice.png"},
    {"title": "Plot", "icon": "assets/icons/plot.png"},
    {"title": "Hotel", "icon": "assets/icons/hotel.png"},
    {"title": "Hostel", "icon": "assets/icons/buildings.png"},
    {"title": "Industry", "icon": "assets/icons/hostel.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.white;
    final bgColor = theme.scaffoldBackgroundColor;
    final cardColor = theme.cardColor;

    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
  backgroundColor: primaryColor,
  elevation: 0,
  leading: IconButton(
    icon: const Icon(Icons.arrow_back, color: Colors.white), // ALWAYS WHITE
    onPressed: () => Navigator.pop(context),
  ),
  title: Text(
    categories[selectedIndex]["title"],
    style: GoogleFonts.lato(
      fontSize: screenWidth * 0.050,
      color: Colors.white, // ALWAYS WHITE
      fontWeight: FontWeight.w600,
    ),
  ),
),


      body: Row(
        children: [
          // ------------------------------------------------------
          // LEFT SIDE MINI SIDEBAR — DARK MODE FIXED
          // ------------------------------------------------------
          Container(
            width: screenWidth * 0.25,
            color: cardColor,
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 20, bottom: 80),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final item = categories[index];
                bool isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? primaryColor.withOpacity(0.18)
                                : theme.dividerColor.withOpacity(0.1),
                            border: Border.all(
                              color: isSelected
                                  ? primaryColor
                                  : theme.dividerColor.withOpacity(0.4),
                              width: 1.3,
                            ),
                          ),
                          child: Image.asset(
                            item["icon"],
                            width: 28,
                            height: 28,
                            color: isSelected ? primaryColor : textColor,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          item["title"],
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? primaryColor : textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ------------------------------------------------------
          // RIGHT SIDE CONTENT — DARK MODE FIXED
          // ------------------------------------------------------
          Expanded(
            child: RightPanelContent(
              categoryTitle: categories[selectedIndex]["title"],
            ),
          ),
        ],
      ),
    );
  }
}

class RightPanelContent extends StatelessWidget {
  final String categoryTitle;

  const RightPanelContent({required this.categoryTitle, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.white;
    final primaryColor = theme.primaryColor;
    final cardColor = theme.cardColor;

    return Container(
      color: theme.scaffoldBackgroundColor,
      padding: const EdgeInsets.all(12),

      child: ListView(
        children: [
          _sectionHeader(context, "$categoryTitle - Recently Viewed"),
          const SizedBox(height: 10),
          _horizontalGrid(primaryColor, cardColor),

          const SizedBox(height: 20),
          _sectionHeader(context, "$categoryTitle - Popular"),
          const SizedBox(height: 10),
          _horizontalGrid(primaryColor, cardColor),

          const SizedBox(height: 20),
          _sectionHeader(context, "$categoryTitle - Latest"),
          const SizedBox(height: 10),
          _horizontalGrid(primaryColor, cardColor),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color ?? Colors.white;

    return Text(
      title,
      style: GoogleFonts.lato(
        fontSize: MediaQuery.of(context).size.width * 0.045,
        fontWeight: FontWeight.bold,
        color: textColor,
      ),
    );
  }

  Widget _horizontalGrid(Color primaryColor, Color cardColor) {
    return SizedBox(
      height: 185,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 8,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) =>
            PropertyCard(primaryColor: primaryColor, cardColor: cardColor),
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final Color primaryColor;
  final Color cardColor;

  const PropertyCard({
    required this.primaryColor,
    required this.cardColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color ?? Colors.white;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PropertyDetailsScreen(),
          ),
        );
      },
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: primaryColor, width: 0.8),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.asset(
                "assets/home2.jpg",
                height: 105,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.home, size: 14, color: primaryColor),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          "Luxury Home",
                          style: GoogleFonts.lato(
                            fontSize: 12,
                            color: textColor.withOpacity(0.7),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    "₹ 3,00,000",
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
