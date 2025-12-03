import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Add property/List property screen.dart';

import 'Listing Manager.dart'; // NEW: listing storage manager

class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({super.key});

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final primaryColor = Theme.of(context).primaryColor;
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final appBarTextColor = Theme.of(context).appBarTheme.foregroundColor ?? Colors.white;

    final isSmallScreen = screenWidth < 600;
    final isMediumScreen = screenWidth >= 600 && screenWidth < 900;

    final listings = ListingManager.instance.listings; // 🔥 LOADING LIVE LISTINGS

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'My Listings',
          style: GoogleFonts.lato(
            fontSize: screenWidth * 0.050,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryColor,
        foregroundColor: appBarTextColor,
        elevation: 0,
        titleSpacing: 0,
        actions: [
          // ⭐ ADD NEW BUTTON
          TextButton.icon(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ListYourPropertyPage()),
              );
              setState(() {}); // refresh after returning
            },
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text("Add New", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),

      body: listings.isEmpty
          ? Center(
              child: Text(
                "No Listings Yet",
                style: GoogleFonts.lato(fontSize: 18, color: primaryColor),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(isSmallScreen ? 12 : (isMediumScreen ? 16 : 20)),
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: listings.length,
                  separatorBuilder: (context, index) => SizedBox(
                      height: isSmallScreen ? 12 : (isMediumScreen ? 16 : 20)),
                  itemBuilder: (context, index) {
                    final item = listings[index];
                    return _buildListingItem(
                      context,
                      isSmallScreen,
                      isMediumScreen,
                      item,
                      index,
                    );
                  },
                ),
              ),
            ),
    );
  }

  Widget _buildListingItem(
      BuildContext context,
      bool isSmall,
      bool isMedium,
      Map<String, dynamic> item,
      int index,
      ) {

    final primaryColor = Theme.of(context).primaryColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final hintColor = Theme.of(context).hintColor;
    final cardColor = Theme.of(context).cardColor;
    final shadowColor = Theme.of(context).shadowColor;

    const Color priceColor = Color(0xff1E8540);
    const Color deleteColor = Colors.red;

    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.14,
      decoration: BoxDecoration(
        border: Border.all(color: primaryColor),
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: shadowColor.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.05 : 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // PROPERTY IMAGE
          Container(
            width: MediaQuery.of(context).size.width * 0.25,
            height: MediaQuery.of(context).size.height * 0.14,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              image: DecorationImage(
                image: item["image"].toString().startsWith("assets/")
                    ? AssetImage(item["image"])
                    : FileImage(File(item["image"])) as ImageProvider,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isSmall ? 12 : (isMedium ? 14 : 16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/house.png',
                              width: MediaQuery.of(context).size.width * 0.045,
                              height: MediaQuery.of(context).size.width * 0.045,
                              color: primaryColor,
                            ),
                            const SizedBox(width: 3),

                            Expanded(
                              child: Text(
                                item["title"] ?? "",
                                style: GoogleFonts.lato(
                                  color: textColor,
                                  fontSize: MediaQuery.of(context).size.width * 0.035,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Text(
                        item["date"] ?? "",
                        style: GoogleFonts.lato(
                          fontSize: 10,
                          color: hintColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 11),

                  Text(
                    item["price"] ?? "",
                    style: GoogleFonts.lato(
                      fontSize: MediaQuery.of(context).size.width * 0.04,
                      fontWeight: FontWeight.bold,
                      color: priceColor,
                    ),
                  ),

                  const SizedBox(height: 7),

                  // ACTION BUTTONS
                  Row(
                    children: [
                      _buildActionButton(
                        assetPath: "assets/icons/edit.png",
                        label: "Edit",
                        color: primaryColor,
                        labelColor: textColor,
                        fontSize: MediaQuery.of(context).size.width * 0.03,
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ListYourPropertyPage(),
                            ),
                          );
                          setState(() {});
                        },
                      ),

                      _buildActionButton(
                        assetPath: "assets/icons/promote.png",
                        label: "Promote",
                        color: primaryColor,
                        labelColor: textColor,
                        fontSize: MediaQuery.of(context).size.width * 0.03,
                        onPressed: () {},
                      ),

                      _buildActionButton(
                        assetPath: "assets/icons/delete.png",
                        label: "Delete",
                        color: deleteColor,
                        labelColor: textColor,
                        fontSize: MediaQuery.of(context).size.width * 0.03,
                        onPressed: () {
                          ListingManager.instance.deleteListing(index);
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String assetPath,
    required String label,
    required Color color,
    required Color labelColor,
    required double fontSize,
    required VoidCallback onPressed,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Image.asset(
        assetPath,
        width: MediaQuery.of(context).size.width * 0.045,
        height: MediaQuery.of(context).size.width * 0.045,
        color: color,
      ),
      label: Text(
        label,
        style: GoogleFonts.lato(color: labelColor, fontSize: fontSize),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
