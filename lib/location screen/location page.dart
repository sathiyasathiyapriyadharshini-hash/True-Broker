import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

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

  @override
  void initState() {
    super.initState();
    _fetchCurrentLocation();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  Future<void> _fetchCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showSnackBar("Location services are disabled");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnackBar("Location permission denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnackBar("Location permissions are permanently denied");
        return;
      }

      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final newPosition = LatLng(pos.latitude, pos.longitude);

      setState(() {
        _currentPosition = newPosition;
      });

      List<Placemark> placemarks =
      await placemarkFromCoordinates(pos.latitude, pos.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        setState(() {
          _currentAddress =
          "${place.street}, ${place.locality}, ${place.administrativeArea}";
          _searchController.text = _currentAddress!;
        });
      }

      if (_currentPosition != null) {
        _mapController.move(_currentPosition!, 15);
      }
    } catch (e) {
      debugPrint("Error getting location: $e");
      _showSnackBar("Error: $e");
    }
  }


  Future<void> _searchAndMoveMap(String location) async {
    try {
      List<Location> locations = await locationFromAddress(location);
      if (locations.isNotEmpty) {
        final target = LatLng(locations.first.latitude, locations.first.longitude);

        if (_currentPosition != null) {
          _mapController.move(target, 14);
          _searchController.text = location;
          setState(() {
            _currentPosition = target;
          });
        } else {
          _showSnackBar("Map controller not initialized yet.");
        }
      } else {
        _showSnackBar("Could not find location: $location");
      }
    } catch (e) {
      _showSnackBar("Error finding location: $e");
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: const Color(0xFF742B88),
        title: Text(
          "Location",
          style: GoogleFonts.lato(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: Color(0xFF742B88)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _searchController,
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: _currentAddress ?? "Fetching current location...",
                        hintStyle: GoogleFonts.lato(
                            fontSize: 14, color: Colors.black54),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onFieldSubmitted: (value) {
                        if (value.isNotEmpty) {
                          _searchAndMoveMap(value);
                        }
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
                    tooltip: "Search Location",
                  ),

                  IconButton(
                    icon: const Icon(Icons.my_location, color: Color(0xFF742B88)),
                    onPressed: _fetchCurrentLocation,
                    tooltip: "Show Current Location",
                  ),
                ],
              ),
            ),

            Flexible(
              flex: 2,
              child: _currentPosition == null
                  ? const Center(child: CircularProgressIndicator())
                  : FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _currentPosition!,
                  initialZoom: 14.0,
                ),
                children: [

                  TileLayer(

                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.your_app',
                  ),


                  MarkerLayer(
                    markers: _currentPosition != null ? [
                      Marker(
                        width: 60.0,
                        height: 60.0,
                        point: _currentPosition!,
                        child: const Icon(
                          Icons.location_on,

                          color: Color(0xFF742B88),
                          size: 36.0,
                        ),
                      ),
                    ] : [],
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


class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
      child: Text(
        title,
        style: GoogleFonts.lato(
          fontSize: screenWidth * 0.045,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}