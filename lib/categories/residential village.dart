import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../home screen/Detail screen.dart';
import '../home screen/filter screen.dart';


const Color _primaryColor = Color(0xff742B88);

class ResidentialvillazScreen extends StatefulWidget {
  const ResidentialvillazScreen({super.key});

  @override
  State<ResidentialvillazScreen> createState() => _ResidentialvillazScreenState();
}

class _ResidentialvillazScreenState extends State<ResidentialvillazScreen> {
  String selectedOption = "Buy";
  String selectedSort = "Price -- High to Low";

  final List<String> sortOptions = [
    "Relevance",
    "Popularity",
    "Price -- Low to High",
    "Price -- High to Low",
    "Newest First",
  ];

  final List<Map<String, dynamic>> properties = [
    {
      "image": "assets/home.jpg",
      "title": "Luxury Family Home",
      "location": "Coimbatore",
      "price": "₹ 3,25,100",
      "beds": 4,
      "baths": 1,
      "area": 400,
    },
    {
      "image": "assets/home image.png",
      "title": "Modern Apartment",
      "location": "Chennai",
      "price": "₹ 2,85,000",
      "beds": 3,
      "baths": 2,
      "area": 350,
    },
    {
      "image": "assets/home.jpg",
      "title": "Luxury Family Home",
      "location": "Bangalore",
      "price": "₹ 5,10,000",
      "beds": 5,
      "baths": 3,
      "area": 600,
    },
    {
      "image": "assets/home image.png",
      "title": "Modern Apartment",
      "location": "Chennai",
      "price": "₹ 2,85,000",
      "beds": 3,
      "baths": 2,
      "area": 350,
    },
    {
      "image": "assets/home.jpg",
      "title": "Luxury Family Home",
      "location": "Bangalore",
      "price": "₹ 5,10,000",
      "beds": 5,
      "baths": 3,
      "area": 600,
    },
    {
      "image": "assets/home image.png",
      "title": "Modern Apartment",
      "location": "Chennai",
      "price": "₹ 2,85,000",
      "beds": 3,
      "baths": 2,
      "area": 350,
    },
  ];

  void _showSortByBottomSheet(BuildContext context, double sizeWidth) {

    final Color textColor = Theme.of(context).textTheme.bodyLarge!.color!;

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).dialogBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setStateInner) {
            return Padding(
              padding: const EdgeInsets.only(top: 12.0, bottom: 4.0, left: 16.0, right: 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[

                  Text(
                    'SORT BY',
                    style: GoogleFonts.lato(
                      fontSize: sizeWidth * 0.04,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff742B88),
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Divider(thickness: 1),


                  ...sortOptions.map((option) {
                    final bool isSelected = option == selectedSort;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedSort = option;
                        });
                        setStateInner(() {
                        });
                        Navigator.pop(context);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              option,
                              style: GoogleFonts.lato(
                                fontSize: sizeWidth * 0.04,
                                color: textColor,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                              ),
                            ),
                            Radio<String>(
                              value: option,
                              groupValue: selectedSort,
                              onChanged: (String? value) {
                                if (value != null) {
                                  setState(() {
                                    selectedSort = value;
                                  });
                                  setStateInner(() {});
                                  Navigator.pop(context);
                                }
                              },
                              activeColor: _primaryColor,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double cardHeight = size.height * 0.18;

    final Color textColor = Theme.of(context).textTheme.bodyLarge!.color!;
    final Color cardBackgroundColor = Theme.of(context).cardColor;
    final Color chipBackgroundColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade700
        : Colors.grey.shade200;

    return Scaffold(
      drawer: const filterscreen(),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: _primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          " Residential Villas",
          style: GoogleFonts.lato(
            fontSize: size.width * 0.050,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        titleSpacing: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: chipBackgroundColor,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            style: TextStyle(color: textColor),
                            decoration: InputDecoration(
                              hintText: "Near by land in Coimbatore",
                              hintStyle: GoogleFonts.lato(fontSize: size.width * 0.035, color: textColor.withOpacity(0.6)),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        const Icon(Icons.search, color: _primaryColor),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Builder(builder: (context) =>
                    IconButton(
                      icon: Image.asset(
                        'assets/icons/vector.png',
                        color: _primaryColor,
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
            const SizedBox(height: 12),


            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: ["Buy", "Rent", "Lease","Sell"].map((option) {
                  bool isSelected = option == selectedOption;

                  IconData optionIcon;
                  if (option == "Buy") {
                    optionIcon = Icons.shopping_cart;
                  } else if (option == "Rent") {
                    optionIcon = Icons.home_work;
                  }else if (option == "Lease") {
                    optionIcon = Icons.assignment;
                  }
                  else {
                    optionIcon = Icons.sell;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      showCheckmark: false,
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            optionIcon,
                            size: 18,
                            color: isSelected ? Colors.white : _primaryColor,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            option,
                            style: GoogleFonts.lato(
                              color: isSelected ? Colors.white : _primaryColor,
                            ),
                          ),
                        ],
                      ),
                      selected: isSelected,
                      selectedColor: _primaryColor,
                      onSelected: (val) {
                        setState(() {
                          selectedOption = option;
                        });
                      },
                      backgroundColor: chipBackgroundColor,
                      shape: const StadiumBorder(
                        side: BorderSide(color: _primaryColor),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedOption,
                  style: GoogleFonts.lato(
                    fontSize: size.width * 0.045,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                GestureDetector(
                  onTap: () => _showSortByBottomSheet(context, size.width),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: [
                        Text("Sort By",
                            style: GoogleFonts.lato(fontSize: size.width * 0.035,color:const Color(0xff742B88))),
                        Icon(Icons.arrow_drop_down, color: textColor),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),


            Expanded(
              child: ListView.builder(
                itemCount: properties.length,
                itemBuilder: (context, index) {
                  final property = properties[index];
                  return InkWell(
                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PropertyDetailsScreen(
                              ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      height: cardHeight * 0.9,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: cardBackgroundColor,
                        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.5)),
                      ),
                      child: Row(
                        children: [

                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              bottomLeft: Radius.circular(12),
                            ),
                            child: Image.asset(
                              property["image"],
                              width: size.width * 0.3,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),


                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/icons/house.png",
                                        height: 18,
                                        width: 18,
                                        color: Color(0xff742B88),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        property["title"],
                                        style: GoogleFonts.lato(
                                          fontSize: size.width * 0.04,
                                          fontWeight: FontWeight.w600,
                                          color: textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on,
                                          color: _primaryColor, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        property["location"],
                                        style: GoogleFonts.lato(
                                          fontSize: size.width * 0.035,
                                          color: textColor.withOpacity(0.7),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    property["price"],
                                    style: GoogleFonts.lato(
                                      fontSize: size.width * 0.045,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xff1E8540),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/icons/bed.png",
                                            width: 16,
                                            height: 16,
                                            color: textColor.withOpacity(0.7),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            "${property["beds"]}",
                                            style: GoogleFonts.lato(fontSize: size.width * 0.03, color: textColor.withOpacity(0.7)),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/icons/bath.png",
                                            width: 16,
                                            height: 16,
                                            color: textColor.withOpacity(0.7),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            "${property["baths"]}",
                                            style: GoogleFonts.lato(fontSize: size.width * 0.03, color: textColor.withOpacity(0.7)),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/icons/sqft.png",
                                            width: 16,
                                            height: 16,
                                            color: textColor.withOpacity(0.7),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            "${property["area"]}",
                                            style: GoogleFonts.lato(fontSize: size.width * 0.03, color: textColor.withOpacity(0.7)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}