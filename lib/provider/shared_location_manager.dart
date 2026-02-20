import 'package:flutter/material.dart';

class SharedLocationManager extends ChangeNotifier {
  String? _selectedCity;
  String? _selectedLocation;

  String? get selectedCity => _selectedCity;
  String? get selectedLocation => _selectedLocation;

  void setLocation(String city, String location) {
    _selectedCity = city;
    _selectedLocation = location;
    notifyListeners();
  }

  void clearLocation() {
    _selectedCity = null;
    _selectedLocation = null;
    notifyListeners();
  }

  bool get hasLocation => _selectedCity != null;
}