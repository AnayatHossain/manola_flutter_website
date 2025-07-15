import 'package:flutter/material.dart';

final images = [
  "assets/images/black t-shirt.png",
  "assets/images/red t-shirt.png",
  "assets/images/cotton pant 1.png",
  "assets/images/grey cotton pant 2.png",
];

final sliderImages = [
  "assets/images/slider_ 1.jpg",
  "assets/images/slider_ 2.jpg",
  "assets/images/slider_ 3.jpg",
  "assets/images/slider_ 4.jpg",
  "assets/images/slider_ 5.jpg",
  "assets/images/slider_ 6.jpg",
  "assets/images/slider_ 7.jpg",
  "assets/images/slider_ 8.jpg",
  "assets/images/slider_ 9.jpg",
];

final List<Map<String, String>> categories = [
  {"title": "Bag", "image": "assets/images/product_ 1.jpg"},
  {"title": "Watches", "image": "assets/images/product_ 2.jpg"},
  {"title": "T-Shirt", "image": "assets/images/product_ 3.jpg"},
  {"title": "Cap", "image": "assets/images/product_ 4.jpg"},
  {"title": "Jeans", "image": "assets/images/product_ 5.jpg"},
  {"title": "Bag", "image": "assets/images/product_ 1.jpg"},
  {"title": "Watches", "image": "assets/images/product_ 2.jpg"},
  {"title": "T-Shirt", "image": "assets/images/product_ 3.jpg"},
  {"title": "Cap", "image": "assets/images/product_ 4.jpg"},
  {"title": "Jeans", "image": "assets/images/product_ 5.jpg"},
  {"title": "Bag", "image": "assets/images/product_ 1.jpg"},
  {"title": "Watches", "image": "assets/images/product_ 2.jpg"},
  {"title": "T-Shirt", "image": "assets/images/product_ 3.jpg"},
  {"title": "Cap", "image": "assets/images/product_ 4.jpg"},
  {"title": "Jeans", "image": "assets/images/product_ 5.jpg"},
  {"title": "Bag", "image": "assets/images/product_ 1.jpg"},
  {"title": "Watches", "image": "assets/images/product_ 2.jpg"},
  {"title": "T-Shirt", "image": "assets/images/product_ 3.jpg"},
  {"title": "Cap", "image": "assets/images/product_ 4.jpg"},
  {"title": "Jeans", "image": "assets/images/product_ 5.jpg"},
];
final List<Map<String, String>> brands = [
  {"title": "Manola", "image": "assets/icons/manola.svg"},
  {"title": "Flex", "image": "assets/icons/flex.svg"},
  {"title": "Lino", "image": "assets/icons/lino.svg"},
  {"title": "Liz Arden", "image": "assets/icons/liz_arden.svg"},
  {"title": "Love", "image": "assets/icons/love.svg"},
  {"title": "Max Bright", "image": "assets/icons/max_bright.png"},
  {"title": "Persol", "image": "assets/icons/persol.svg"},
  {"title": "Si-bon", "image": "assets/icons/sibon.svg"},
  {"title": "Kent", "image": "assets/icons/kent.png"},
  {"title": "Elly", "image": "assets/icons/elly.svg"},
];

final List<Map<String, dynamic>> products = List.generate(32, (index) {
  return {
    "category": ["Hoodie", "Sneakers", "Shirt", "T-Shirt", "Backpack"][index % 5],
    "title": [
      "Men's Full-Zip Eco-Smart Hoodie All variant",
      "Skechers Men's Go Walk Max-athletic Air Mesh",
      "Essentials Men's Regular-Fit Long-Sleeve Oxford Shirt",
      "Essentials Men's Short-Sleeve Crewneck T-Shirt",
      "Travel Laptop Backpack, Business Anti Theft Slim ..."
    ][index % 5],
    "price": [35.8, 45.0, 24.1, 12.0, 25.0][index % 5],
    "rating": 4.9,
    "reviews": 2356,
    "sold": 16 + (index % 10),
    "stock": 30,
    "image": "assets/images/product_ ${(index % 32) + 1}.jpg"
  };
});

final List<Map<String, dynamic>> offerProducts = List.generate(32, (index) {
  return {
    "category": ["Hoodie", "Sneakers", "Shirt", "T-Shirt", "Backpack"][index % 5],
    "title": [
      "Men's Full-Zip Eco-Smart Hoodie All variant",
      "Skechers Men's Go Walk Max-athletic Air Mesh",
      "Essentials Men's Regular-Fit Long-Sleeve Oxford Shirt",
      "Essentials Men's Short-Sleeve Crewneck T-Shirt",
      "Travel Laptop Backpack, Business Anti Theft Slim ..."
    ][index % 5],
    "price": [35.8, 45.0, 24.1, 12.0, 25.0][index % 5],
    "rating": 4.9,
    "reviews": 2356,
    "sold": 16 + (index % 10),
    "stock": 30,
    "image": "assets/images/offer_${(index % 7) + 1}.jpg"
  };
});

final List<Map<String, dynamic>> comboOffer = List.generate(32, (index) {
  return {
    "category": ["Hoodie", "Sneakers", "Shirt", "T-Shirt", "Backpack"][index % 5],
    "title": [
      "Men's Full-Zip Eco-Smart Hoodie All variant",
      "Skechers Men's Go Walk Max-athletic Air Mesh",
      "Essentials Men's Regular-Fit Long-Sleeve Oxford Shirt",
      "Essentials Men's Short-Sleeve Crewneck T-Shirt",
      "Travel Laptop Backpack, Business Anti Theft Slim ..."
    ][index % 5],
    "price": [35.8, 45.0, 24.1, 12.0, 25.0][index % 5],
    "rating": 4.9,
    "reviews": 2356,
    "sold": 16 + (index % 10),
    "stock": 30,
    "image": "assets/images/combo_offer.png"
  };
});

/*final List<Map<String, dynamic>> notifications = [
  {
    'type': 'order',
    'title': 'New Order Received',
    'message': 'Your order #12345 has been successfully placed.',
    'time': '2 hours ago',
    'read': false,
    'icon': Icons.local_shipping_outlined,
    'iconColor': AppTheme.success,
  },
  {
    'type': 'promo',
    'title': 'Special Offer',
    'message': 'Get 50% off on all electronics this weekend!',
    'time': '1 hours ago',
    'read': false,
    'icon': Icons.local_offer_outlined,
    'iconColor': AppTheme.primaryColor,
  },
  {
    'type': 'payment',
    'title': 'Payment Successful',
    'message': 'Payment of \$50.00 has been successfully completed.',
    'time': '3 hours ago',
    'read': false,
    'icon': Icons.payment_outlined,
    'iconColor': AppTheme.success,
  },
  {
    'type': 'alert',
    'title': 'Priority Drop Alert',
    'message': 'Price of your item has dropped below our target',
    'time': '5 hours ago',
    'read': true,
    'icon': Icons.notifications_outlined,
    'iconColor': AppTheme.warning,
  },
  {
    'type': 'system',
    'title': 'System Update',
    'message': 'Your account settings have been updated.',
    'time': '1 day ago',
    'read': true,
    'icon': Icons.system_update_outlined,
    'iconColor': AppTheme.secondaryColor,
  },
  {
    'type': 'order',
    'title': 'New Order Received',
    'message': 'Your order #12345 has been successfully placed.',
    'time': '2 hours ago',
    'read': false,
    'icon': Icons.local_shipping_outlined,
    'iconColor': AppTheme.success,
  },
  {
    'type': 'promo',
    'title': 'Special Offer',
    'message': 'Get 50% off on all electronics this weekend!',
    'time': '1 hours ago',
    'read': false,
    'icon': Icons.local_offer_outlined,
    'iconColor': AppTheme.primaryColor,
  },
  {
    'type': 'payment',
    'title': 'Payment Successful',
    'message': 'Payment of \$50.00 has been successfully completed.',
    'time': '3 hours ago',
    'read': false,
    'icon': Icons.payment_outlined,
    'iconColor': AppTheme.success,
  },
  {
    'type': 'alert',
    'title': 'Priority Drop Alert',
    'message': 'Price of your item has dropped below our target',
    'time': '5 hours ago',
    'read': true,
    'icon': Icons.notifications_outlined,
    'iconColor': AppTheme.warning,
  },
  {
    'type': 'system',
    'title': 'System Update',
    'message': 'Your account settings have been updated.',
    'time': '1 day ago',
    'read': true,
    'icon': Icons.system_update_outlined,
    'iconColor': AppTheme.secondaryColor,
  },
];*/

final List<Map<String, String>> languages = [
  {'code': 'en', 'name': 'English', 'nativeName': 'English'},
  {'code': 'bn', 'name': 'Bangle', 'nativeName': 'Bangle'},
  {'code': 'es', 'name': 'Spanish', 'nativeName': 'Espalier'},
  {'code': 'fr', 'name': 'French', 'nativeName': 'Français'},
  {'code': 'de', 'name': 'German', 'nativeName': 'Deutsch'},
  {'code': 'it', 'name': 'Italian', 'nativeName': 'Italiano'},
];

final List<Map<String, dynamic>> messages = [
  {
    'message': "Asslamu-Alaikum, there!",
    'isMe': false,
    'time': "2:30 PM",
    'status': "read",
  },
  {
    'message': "Wolaikum-Assalam, How can I help you today?",
    'isMe': true,
    'time': "2:31 PM",
    'status': "read",
  },
  {
    'message': "I have a question about my recent order",
    'isMe': false,
    'time': "2:32 PM",
    'status': "read",
  },
  {
    'message':
    "Of course! I\'d be happy to help. Could you please provide Order ID.",
    'isMe': true,
    'time': "2:30 PM",
    'status': "read",
  },
];

final List<Map<String, dynamic>> chatList = [
  {
    'name': 'Anayat Hossain',
    'lastMessage': 'Asslamu-Alaikum, there!',
    'time': '2:30 PM',
    'unreadCount': 2,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': true,
  },
  {
    'name': 'Shajuddin',
    'lastMessage': 'The package has been delivered',
    'time': '1:45 PM',
    'unreadCount': 0,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': false,
  },
  {
    'name': 'Hasan Al Banna',
    'lastMessage': 'Provide more details for the order',
    'time': '3:30 PM',
    'unreadCount': 3,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': true,
  },
  {
    'name': 'Anayat Hossain',
    'lastMessage': 'Asslamu-Alaikum, there!',
    'time': '2:30 PM',
    'unreadCount': 2,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': true,
  },
  {
    'name': 'Shajuddin',
    'lastMessage': 'The package has been delivered',
    'time': '1:45 PM',
    'unreadCount': 0,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': false,
  },
  {
    'name': 'Hasan Al Banna',
    'lastMessage': 'Provide more details for the order',
    'time': '3:30 PM',
    'unreadCount': 3,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': true,
  },
  {
    'name': 'Anayat Hossain',
    'lastMessage': 'Asslamu-Alaikum, there!',
    'time': '2:30 PM',
    'unreadCount': 2,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': true,
  },
  {
    'name': 'Shajuddin',
    'lastMessage': 'The package has been delivered',
    'time': '1:45 PM',
    'unreadCount': 0,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': false,
  },
  {
    'name': 'Hasan Al Banna',
    'lastMessage': 'Provide more details for the order',
    'time': '3:30 PM',
    'unreadCount': 3,
    'avatar': 'assets/images/profile.JPG',
    'isOnline': true,
  },
];

/*final List<OnboardingData> pages = [
  OnboardingData(
    title: "Discover Latest Deals",
    description: "Get access to exclusive discounts and trending deals. "
        "Save more with our group-buying offers and special promotions!",
    image: "assets/images/onboarding1.png",
  ),
  OnboardingData(
    title: "Easy Shopping Experience",
    description: "Enjoy a seamless and hassle-free shopping journey. "
        "Browse, compare, and purchase your favorite products effortlessly!",
    image: "assets/images/onboarding2.png",
  ),
  OnboardingData(
    title: "Secure Payments",
    description:
    "Shop with confidence using our secure and reliable payment system. "
        "Your transactions are encrypted and protected at all times!",
    image: "assets/images/onboarding3.png",
  ),
];*/

final sortOptions = [
  'Popular',
  'Newest',
  'Price: Low to High',
  'Price: High to Low',
  'Rating'
];
final activeFilters = ['\$0 - \$1000', 'Brand: A', 'Size: M', 'In Stock'];

final sizes = ['S', 'M', 'L', 'XL', 'XXL'];
final colors = [
  Colors.red,
  Colors.blue,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.purple,
  Colors.pink,
  Colors.brown,
  Colors.grey,
  Colors.black
];

final filters = [
  'All',
  '5⭐',
  '4⭐',
  '3⭐',
  '2⭐',
  '1⭐',
  'With Photos',
];

final Map<int, double> percentage = {
  5: 0.65,
  4: 0.20,
  3: 0.10,
  2: 0.03,
  1: 0.02,
};