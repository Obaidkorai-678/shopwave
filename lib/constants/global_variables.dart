// import 'package:flutter/material.dart';

// String uri = 'http://10.0.2.2:3000';

// class GlobalVariables {
//   // COLORS
//   static const appBarGradient = LinearGradient(
//     colors: [
//       Color.fromARGB(255, 29, 201, 192),
//       Color.fromARGB(255, 125, 221, 216),
//     ],
//     stops: [0.5, 1.0],
//   );

//   static const secondaryColor = Color.fromRGBO(255, 153, 0, 1);
//   static const backgroundColor = Colors.white;
//   static const Color greyBackgroundColor = Color(0xffebecee);
//   static var selectedNavBarColor = Colors.cyan[800]!;
//   static const unselectedNavBarColor = Colors.black87;

//   // STATIC IMAGES
//   static const List<String> carouselImages = [
//     'assets/images/banner1.jpg',
//     'assets/images/banner2.jpg',
//     'assets/images/banner3.jpg',
//     'assets/images/banner4.jpg',
//     'assets/images/banner5.jpg',
//   ];

//   static const List<Map<String, String>> categoryImages = [
//     {'title': 'Mobiles', 'image': 'assets/images/mobiles.jpeg'},
//     {'title': 'Essentials', 'image': 'assets/images/essentials.jpeg'},
//     {'title': 'Appliances', 'image': 'assets/images/appliances.jpeg'},
//     {'title': 'Books', 'image': 'assets/images/books.jpeg'},
//     {'title': 'Fashion', 'image': 'assets/images/fashion.jpeg'},
//   ];
// }



import 'package:flutter/material.dart';
 
String uri = 'http://10.0.2.2:3000';
 
class GlobalVariables {
  // COLORS
  static const appBarGradient = LinearGradient(
    colors: [
      Color.fromARGB(255, 29, 201, 192),
      Color.fromARGB(255, 125, 221, 216),
    ],
    stops: [0.5, 1.0],
  );
 
  static const secondaryColor = Color.fromRGBO(255, 153, 0, 1);
  static const backgroundColor = Colors.white;
  static const Color greyBackgroundColor = Color(0xffebecee);
  static var selectedNavBarColor = Colors.cyan[800]!;
  static const unselectedNavBarColor = Colors.black87;
 
  // ---------------------------------------------------------------------------
  // MODERN DESIGN SYSTEM (additive — existing values above are unchanged)
  // ---------------------------------------------------------------------------
 
  // Brand + semantic colors
  static const Color primaryColor = secondaryColor; // brand orange
  static const Color primaryColorDark = Color(0xFFF57C00);
  static const Color surfaceColor = Colors.white;
  static const Color scaffoldColor = Color(0xFFF6F7F9);
  static const Color textPrimary = Color(0xFF1A1D1F);
  static const Color textSecondary = Color(0xFF6F767E);
  static const Color borderColor = Color(0xFFE7E9EC);
  static const Color fieldFillColor = Color(0xFFF3F4F6);
  static const Color successColor = Color(0xFF2E7D32);
  static const Color errorColor = Color(0xFFE53935);
 
  // Warm brand gradient (used for hero headers, matches auth design)
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFB247), Color(0xFFFF7A00)],
  );
 
  // Spacing scale (8 / 16 / 24)
  static const double spaceXS = 4;
  static const double spaceS = 8;
  static const double spaceM = 16;
  static const double spaceL = 24;
  static const double spaceXL = 32;
 
  // Corner radii
  static const double radiusS = 12;
  static const double radiusM = 16;
  static const double radiusL = 20;
  static const double radiusPill = 999;
 
  // Soft, premium shadow
  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.06),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ];
 
  static List<BoxShadow> get subtleShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ];
 
  // STATIC IMAGES
  static const List<String> carouselImages = [
    'assets/images/banner1.jpg',
  ];
 
  static const List<Map<String, String>> categoryImages = [
    {'title': 'Mobiles', 'image': 'assets/images/mobiles.jpeg'},
    {'title': 'Essentials', 'image': 'assets/images/essentials.jpeg'},
    {'title': 'Appliances', 'image': 'assets/images/appliances.jpeg'},
    {'title': 'Books', 'image': 'assets/images/books.jpeg'},
    {'title': 'Fashion', 'image': 'assets/images/fashion.jpeg'},
    {'title': 'Mobiles', 'image': 'assets/images/mobiles.png'},
    {'title': 'Essentials', 'image': 'assets/images/essentials.png'},
    {'title': 'Appliances', 'image': 'assets/images/appliances.png'},
    {'title': 'Books', 'image': 'assets/images/books.png'},
    {'title': 'Fashion', 'image': 'assets/images/fashion.png'},
  ];
}