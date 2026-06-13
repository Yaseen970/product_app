import 'package:shared_preferences/shared_preferences.dart';

class WishlistService {
  static const String _key = 'wishlist';

  // Get all wishlist IDs
  Future<List<int>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    return list.map((id) => int.parse(id)).toList();
  }

  // Add to wishlist
  Future<void> addToWishlist(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    if (!list.contains(productId.toString())) {
      list.add(productId.toString());
      await prefs.setStringList(_key, list);
    }
  }

  // Remove from wishlist
  Future<void> removeFromWishlist(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    list.remove(productId.toString());
    await prefs.setStringList(_key, list);
  }

  // Check if product is in wishlist
  Future<bool> isWishlisted(int productId) async {
    final list = await getWishlist();
    return list.contains(productId);
  }

  // Toggle wishlist
  Future<bool> toggleWishlist(int productId) async {
    final wishlisted = await isWishlisted(productId);
    if (wishlisted) {
      await removeFromWishlist(productId);
      return false;
    } else {
      await addToWishlist(productId);
      return true;
    }
  }
}