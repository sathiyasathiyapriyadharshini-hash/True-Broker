import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../home screen/Detail screen.dart';
//import '../home screen/home page.dart';
import 'WishlistManager.dart';

class WhishlistScreen extends StatefulWidget {
  const WhishlistScreen({super.key});

  @override
  State<WhishlistScreen> createState() => _WhishlistScreenState();
}

class _WhishlistScreenState extends State<WhishlistScreen> {

  @override
  Widget build(BuildContext context) {


    final _wishlistManager = context.watch<WishlistManager>();

    final screenWidth = MediaQuery.of(context).size.width;
    final primaryColor = Theme.of(context).primaryColor;
    final appBarTextColor = Theme.of(context).appBarTheme.foregroundColor ?? Colors.white;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: Text(
          "Wish List",
          style: GoogleFonts.lato(
            fontSize: screenWidth * 0.050,
            color: appBarTextColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: appBarTextColor),

          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(screenWidth * 0.03),

              child: _wishlistManager.wishlist.isEmpty
                  ? Center(
                child: Text(
                  "Your Wishlist is empty. Start adding properties!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    fontSize: screenWidth * 0.045,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
                  : ListView.separated(
                itemCount: _wishlistManager.wishlist.length,
                separatorBuilder: (_, __) => SizedBox(height: screenWidth * 0.02),
                itemBuilder: (context, index) {
                  final item = _wishlistManager.wishlist[index];
                  return _buildWishCard(
                    context,
                    item.image,
                    item.title,
                    item.price,
                        () {


                      _wishlistManager.removeItem(item);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}


Widget _buildWishCard(
    BuildContext context,
    String image,
    String title,
    String price,
    VoidCallback onDelete,
    ) {
  final size = MediaQuery.of(context).size;

  final primaryColor = Theme.of(context).primaryColor;
  final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

  const Color priceColor = Color(0xff1E8540);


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
      width: size.width * 0.98,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryColor),
        color: Theme.of(context).cardColor,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            child: Image.asset(
              image,
              width: size.width * 0.3,
              height: size.height * 0.13,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: size.width * 0.03),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/icons/house.png',
                        width: 20,
                        height: 20,
                        color: primaryColor,
                      ),
                      SizedBox(width: size.width * 0.02),
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.lato(
                            fontSize: size.width * 0.032,
                            color: textColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.01),
                  Text(
                    price,
                    style: GoogleFonts.lato(
                      fontSize: size.width * 0.042,
                      fontWeight: FontWeight.bold,
                      color: priceColor,
                    ),
                  ),
                  SizedBox(height: size.height * 0.01),

                  GestureDetector(
                    onTap: onDelete,
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/icons/delete.png',
                          width: 20,
                          height: 20,
                          color: Colors.red,
                        ),
                        SizedBox(width: size.width * 0.01),
                        Text(
                          "Remove",
                          style: GoogleFonts.lato(
                            fontSize: size.width * 0.04,
                            color: textColor,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}