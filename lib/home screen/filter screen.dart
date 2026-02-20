import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home page.dart';

class filterscreen extends StatefulWidget {
  const filterscreen({super.key});

  @override
  State<filterscreen> createState() => _filterscreenState();
}

class _filterscreenState extends State<filterscreen> {
  String selectedPropertyType = "All Types";

  // ⭐ NEW DROPDOWN STATE
  String selectedLookingFor = "All Types";

  String selectedLocation = "All Location";
  String selectedBhk = "Any BHK";

  static const double _minPrice = 100000;
  static const double _maxPrice = 10000000;
  double _selectedMaxPrice = _maxPrice;

  bool waterSupply = true;
  bool powerBackup = false;
  bool publicTransport = false;
  bool nearSchools = false;
  bool nearHospitals = false;
  bool parking = false;
  bool gym = false;
  bool swimming = false;
  bool security = false;

  void _clearFilters() {
    setState(() {
      selectedPropertyType = "All Types";
      selectedLookingFor = "Buy";
      selectedLocation = "All Location";
      selectedBhk = "Any BHK";

      _selectedMaxPrice = _maxPrice;
      waterSupply = true;
      powerBackup = false;
      publicTransport = false;
      nearSchools = false;
      nearHospitals = false;
      parking = false;
      gym = false;
      swimming = false;
      security = false;
    });
  }

  String _formatPrice(double price) {
    if (price == _maxPrice) return 'Max (₹1 Cr+)';

    final formatter = price.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
    return '₹$formatter';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryColor = theme.primaryColor;
    final textColor = theme.textTheme.bodyLarge?.color;
    final dialogBackgroundColor = theme.dialogBackgroundColor;
    final iconColor = theme.iconTheme.color;

    return Scaffold(
      backgroundColor: Colors.black54, // semi-dark backdrop
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.pop(context); // dismiss when background tapped ✅
        },
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: size.width * 0.8,
                child: GestureDetector(
                  onTap: () {}, // prevent closing when tapping inside filter
                  child: Scaffold(
                    backgroundColor: dialogBackgroundColor,
                    body: SafeArea(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(size.width * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/icons/vector.png',
                                      color: primaryColor,
                                      width: size.width * 0.06,
                                      height: size.width * 0.06,
                                    ),
                                    SizedBox(width: size.width * 0.03),
                                    Text(
                                      "Filter Properties",
                                      style: GoogleFonts.lato(
                                        fontSize: 16,
                                        color: primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    color: iconColor,
                                    size: size.width * 0.06,
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                ),
                              ],
                            ),

                            SizedBox(height: size.height * 0.03),

                            // -------------------------
                            // PROPERTY TYPE
                            // -------------------------
                            Text(
                              "Property Type",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),

                            DropdownButtonFormField(
                              value: selectedPropertyType,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: textColor ?? Colors.grey,
                                  ),
                                ),
                              ),
                              items:
                                  [
                                        "All Types",
                                        "House",
                                        "Land",
                                        "Villa",
                                        "Plot",
                                      ]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e,
                                            style: GoogleFonts.lato(
                                              fontSize: 14,
                                              color: textColor,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (val) =>
                                  setState(() => selectedPropertyType = val!),
                            ),

                            SizedBox(height: size.height * 0.02),

                            // ⭐ ⭐ ⭐ NEW DROPDOWN ADDED BELOW PROPERTY TYPE ⭐ ⭐ ⭐
                            Text(
                              "What are you looking for?",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),

                            DropdownButtonFormField(
                              value: selectedLookingFor,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: textColor ?? Colors.grey,
                                  ),
                                ),
                              ),
                              items:
                                  ["All Types", "Buy", "Sell", "Rent", "Lease"]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e,
                                            style: GoogleFonts.lato(
                                              fontSize: 14,
                                              color: textColor,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (val) =>
                                  setState(() => selectedLookingFor = val!),
                            ),

                            SizedBox(height: size.height * 0.02),

                            // -------------------------
                            // PRICE
                            // -------------------------
                            Text(
                              "Max Price",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),

                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _formatPrice(_minPrice),
                                    style: GoogleFonts.lato(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                  Text(
                                    _formatPrice(_selectedMaxPrice),
                                    style: GoogleFonts.lato(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: _clearFilters,
                                    child: Icon(
                                      Icons.refresh,
                                      color: primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Slider(
                              value: _selectedMaxPrice,
                              min: _minPrice,
                              max: _maxPrice,
                              divisions: 99,
                              activeColor: primaryColor,
                              onChanged: (value) =>
                                  setState(() => _selectedMaxPrice = value),
                            ),

                            // -------------------------
                            // LOCATION
                            // -------------------------
                            SizedBox(height: size.height * 0.02),
                            Text(
                              "Location",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),

                            DropdownButtonFormField(
                              value: selectedLocation,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: textColor ?? Colors.grey,
                                  ),
                                ),
                              ),
                              items:
                                  [
                                        "All Location",
                                        "City Center",
                                        "Suburbs",
                                        "Outskirts",
                                      ]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e,
                                            style: GoogleFonts.lato(
                                              fontSize: 14,
                                              color: textColor,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (val) =>
                                  setState(() => selectedLocation = val!),
                            ),

                            SizedBox(height: size.height * 0.02),

                            // -------------------------
                            // AMENITIES
                            // -------------------------
                            Text(
                              "Amenities",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            CheckboxListTile(
                              value: waterSupply,
                              title: Text(
                                "24/7 Water Supply",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) =>
                                  setState(() => waterSupply = v!),
                            ),

                            CheckboxListTile(
                              value: powerBackup,
                              title: Text(
                                "Power Backup",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) =>
                                  setState(() => powerBackup = v!),
                            ),

                            CheckboxListTile(
                              value: publicTransport,
                              title: Text(
                                "Public Transport",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) =>
                                  setState(() => publicTransport = v!),
                            ),

                            CheckboxListTile(
                              value: nearSchools,
                              title: Text(
                                "Near Schools",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) =>
                                  setState(() => nearSchools = v!),
                            ),

                            CheckboxListTile(
                              value: nearHospitals,
                              title: Text(
                                "Near Hospitals",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) =>
                                  setState(() => nearHospitals = v!),
                            ),

                            CheckboxListTile(
                              value: parking,
                              title: Text(
                                "Parking",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) => setState(() => parking = v!),
                            ),

                            CheckboxListTile(
                              value: gym,
                              title: Text(
                                "Gym",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) => setState(() => gym = v!),
                            ),

                            CheckboxListTile(
                              value: swimming,
                              title: Text(
                                "Swimming Pool",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) => setState(() => swimming = v!),
                            ),

                            CheckboxListTile(
                              value: security,
                              title: Text(
                                "24/7 Security",
                                style: GoogleFonts.lato(
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              activeColor: primaryColor,
                              onChanged: (v) => setState(() => security = v!),
                            ),

                            SizedBox(height: size.height * 0.02),

                            // -------------------------
                            // BHK
                            // -------------------------
                            Text(
                              "BHK (for Apartments/Houses)",
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),

                            DropdownButtonFormField(
                              value: selectedBhk,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: textColor ?? Colors.grey,
                                  ),
                                ),
                              ),
                              items:
                                  [
                                        "Any BHK",
                                        "1 BHK",
                                        "2 BHK",
                                        "3 BHK",
                                        "4+ BHK",
                                      ]
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e,
                                            style: GoogleFonts.lato(
                                              fontSize: 14,
                                              color: textColor,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (val) =>
                                  setState(() => selectedBhk = val!),
                            ),

                            const SizedBox(height: 0), // ⭐ EXTRA SPACE ADDED
                          ],
                        ),
                      ),
                    ),

                    // ⭐ FIXED BUTTONS NOT HIDDEN ANYMORE
                    bottomNavigationBar: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          12,
                          12,
                          12,
                          43,
                        ), // 🔥 EXTRA BOTTOM PADDING
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _clearFilters,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  side: BorderSide(
                                    color: isDark ? primaryColor : Colors.grey,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  "Clear",
                                  style: GoogleFonts.lato(
                                    fontSize: 16,
                                    color: textColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  "Apply",
                                  style: GoogleFonts.lato(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
