import 'package:flutter/foundation.dart';

class ListingManager extends ChangeNotifier {
  // -------------------------
  //  Singleton Instance
  // -------------------------
  static final ListingManager _instance = ListingManager._internal();
  static ListingManager get instance => _instance;

  ListingManager._internal();

  // -------------------------
  //  Main Listings Storage
  // -------------------------
  final List<Map<String, dynamic>> _listings = [];

  List<Map<String, dynamic>> get listings => _listings;

  // -------------------------
  //  Add Listing
  // -------------------------
  void addListing(Map<String, dynamic> listing) {
    _listings.insert(0, listing); // newest at top
    notifyListeners();
  }

  // -------------------------
  //  Delete Listing
  // -------------------------
  void deleteListing(int index) {
    _listings.removeAt(index);
    notifyListeners();
  }
}
