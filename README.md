# Product App - Flutter Interview Assignment

## GitHub Repo
https://github.com/Yaseen970/product_app

## Features
- Fetch products from DummyJSON API
- Display products with image, title, price, rating
- Search by title with debounce (500ms)
- Filter by category using chips
- Infinite scroll pagination
- Product detail screen
- Wishlist with heart icon (local storage)

## Tech Stack
- Flutter 3.44.2 / Dart 3.12.2
- http - API calls
- cached_network_image - Image loading
- shared_preferences - Wishlist storage

## Setup Steps
1. Clone the repo
   git clone https://github.com/Yaseen970/product_app.git
2. Install dependencies
   flutter pub get
3. Run the app
   flutter run

## Project Structure
lib/
├── main.dart
├── models/product.dart
├── services/api_service.dart
├── services/wishlist_service.dart
├── utils/debouncer.dart
├── widgets/product_card.dart
└── screens/
    ├── product_list_screen.dart
    ├── product_detail_screen.dart
    └── wishlist_screen.dart

## DSA Solutions
- dsa/solutions.dart
  - Two Sum - O(n) using HashMap
  - Longest Substring - O(n) sliding window

## Java Solutions
- java/Solutions.java
  - Reverse string without built-in methods
  - Find duplicate elements in array