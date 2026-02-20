import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class Property {
  final String title;
  final String location;
  final String price;
  final int beds;
  final int baths;
  final int area;
  final String imageUrl;
  final String tag;
  final Color tagColor;
  final LatLng coordinates;

  Property({
    required this.title,
    required this.location,
    required this.price,
    required this.beds,
    required this.baths,
    required this.area,
    required this.imageUrl,
    required this.tag,
    required this.tagColor,
    required this.coordinates,
  });
}

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final MapController _mapController = MapController();
  LatLng? _currentPosition;
  String? _currentAddress;
  final TextEditingController _searchController = TextEditingController();

  List<Property> _allProperties = [];
  List<Property> _filteredProperties = [];
  String _currentSearchLocation = '';

  @override
  void initState() {
    super.initState();
    _initializeProperties();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchCurrentLocation());
  }

  void _initializeProperties() {
    _allProperties = [
      Property(
        title: "Luxury Family Home",
        location: "Coimbatore, Sector 13",
        price: "₹395,000",
        beds: 4,
        baths: 1,
        area: 400,
        imageUrl: "assets/home2.jpg",
        tag: "FOR SALE",
        tagColor: const Color(0xff1E8540),
        coordinates: LatLng(11.0168, 76.9558),
      ),
      Property(
        title: "Modern Apartment",
        location: "2nd Ave, Saket",
        price: "₹250,000",
        beds: 3,
        baths: 2,
        area: 350,
        imageUrl: "assets/home3.png",
        tag: "FOR SALE",
        tagColor: const Color(0xff1E8540),
        coordinates: LatLng(28.5245, 77.2066),
      ),
    ];

    _filteredProperties = _allProperties;
  }

  Future<void> _fetchCurrentLocation() async {
    try {
      bool active = await Geolocator.isLocationServiceEnabled();
      if (!active) return;

      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) return;

      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final latLng = LatLng(pos.latitude, pos.longitude);

      setState(() => _currentPosition = latLng);

      List<Placemark> place = await placemarkFromCoordinates(pos.latitude, pos.longitude);
      if (place.isNotEmpty) {
        final p = place.first;
        final addr = "${p.street}, ${p.locality}, ${p.administrativeArea}";

        setState(() {
          _currentAddress = addr;
          _searchController.text = addr;
          _currentSearchLocation = addr;
        });

        _filterProperties(addr);
      }

      Future.delayed(const Duration(milliseconds: 150), () {
        _mapController.move(latLng, 15);
      });
    } catch (_) {}
  }

  Future<void> _searchAndMoveMap(String query) async {
    FocusScope.of(context).unfocus(); // CLOSE KEYBOARD

    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isEmpty) return;

      final loc = LatLng(locations.first.latitude, locations.first.longitude);

      setState(() {
        _currentPosition = loc;
        _currentSearchLocation = query;
      });

      _filterProperties(query);

      Future.delayed(const Duration(milliseconds: 80), () {
        _mapController.move(loc, 14);
      });
    } catch (_) {}
  }

  void _filterProperties(String text) {
    final t = text.toLowerCase();
    setState(() {
      _filteredProperties = _allProperties.where((p) {
        return p.title.toLowerCase().contains(t) ||
            p.location.toLowerCase().contains(t);
      }).toList();
    });
  }

  // ========== PROPERTY CARD UI ==========
  Widget _buildPropertyCard(Property p, double width) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: dark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          if (!dark)
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(p.imageUrl, height: 120, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: p.tagColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    p.tag,
                    style: GoogleFonts.lato(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  p.title,
                  style: GoogleFonts.lato(
                      fontSize: 16, fontWeight: FontWeight.bold, color: dark ? Colors.white : Colors.black),
                ),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: dark ? Colors.grey[400] : Colors.grey[700]),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        p.location,
                        style: GoogleFonts.lato(fontSize: 12, color: dark ? Colors.grey[400] : Colors.grey[700]),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  p.price,
                  style: GoogleFonts.lato(
                      fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xff1E8540)),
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
    final dark = Theme.of(context).brightness == Brightness.dark;

    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: dark ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF742B88),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text("Location", style: GoogleFonts.lato(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context, _currentSearchLocation),
        ),
      ),

      body: Column(
        children: [
          // SEARCH BAR
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: dark ? Colors.grey[900] : Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                if (!dark)
                  const BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.location_on, color: const Color(0xFF742B88)),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _searchController,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      color: dark ? Colors.white : Colors.black,
                    ),
                    decoration: InputDecoration(
                      hintText: _currentAddress ?? "Search location...",
                      hintStyle: GoogleFonts.lato(
                        fontSize: 14,
                        color: dark ? Colors.white54 : Colors.black54,
                      ),
                      border: InputBorder.none,
                    ),
                    onFieldSubmitted: (v) {
                      if (v.isNotEmpty) _searchAndMoveMap(v);
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.search, color: Color(0xFF742B88)),
                  onPressed: () {
                    if (_searchController.text.isNotEmpty) {
                      _searchAndMoveMap(_searchController.text);
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.my_location, color: Color(0xFF742B88)),
                  onPressed: _fetchCurrentLocation,
                ),
              ],
            ),
          ),

          // MAP
          Expanded(
            flex: 2,
            child: _currentPosition == null
                ? const Center(child: CircularProgressIndicator())
                : FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: _currentPosition!,
                      initialZoom: 14,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.your_app',
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: _currentPosition!,
                            width: 50,
                            height: 50,
                            child: const Icon(Icons.location_on, color: Color(0xFF742B88), size: 36),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),

          // ========== HIDE THIS WHEN KEYBOARD OPENS ==========
          if (!keyboardOpen)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Properties in your area",
                    style: GoogleFonts.lato(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF742B88),
                    ),
                  ),
                  Text(
                    "${_filteredProperties.length} found",
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      color: dark ? Colors.white54 : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

          // ========== PROPERTY LIST HIDDEN WHEN KEYBOARD OPENS ==========
          if (!keyboardOpen)
            Expanded(
              flex: 2,
              child: _filteredProperties.isEmpty
                  ? Center(
                      child: Text("No properties found",
                          style: GoogleFonts.lato(color: dark ? Colors.white : Colors.black54)),
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _filteredProperties.length,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      itemBuilder: (c, i) => _buildPropertyCard(_filteredProperties[i], 260),
                    ),
            ),
        ],
      ),
    );
  }
}
