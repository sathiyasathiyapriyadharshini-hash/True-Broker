import 'package:flutter/foundation.dart';

class WishlistItem {
  final String title;
  final String price;
  final String image;

  WishlistItem({required this.title, required this.price, required this.image});


  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is WishlistItem &&
              runtimeType == other.runtimeType &&
              title == other.title &&
              price == other.price &&
              image == other.image;

  @override
  int get hashCode => title.hashCode ^ price.hashCode.toInt() ^ image.hashCode;
}



class WishlistManager extends ChangeNotifier {

  static final WishlistManager _instance = WishlistManager._internal();

  factory WishlistManager() {
    return _instance;
  }

  WishlistManager._internal();

  final List<WishlistItem> _wishlist = [];

  List<WishlistItem> get wishlist => _wishlist;


  final WishlistItem propertyItem = WishlistItem(
    title: "Modern Luxury House ",
    price: "₹4,50,000",
    image: "assets/home.jpg",
  );

  bool addItem(WishlistItem item) {
    if (!_wishlist.contains(item)) {
      _wishlist.add(item);
      notifyListeners();
      return true;
    }
    return false;
  }


  bool removeItem(WishlistItem item) {
    bool removed = _wishlist.remove(item);
    if (removed) {

      notifyListeners();
    }
    return removed;
  }


  bool isWishlisted(WishlistItem item) {
    return _wishlist.contains(item);
  }
}