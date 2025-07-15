import 'package:flutter/material.dart';
import 'home_screen/widgets/about_us.dart';
import 'home_screen/widgets/bottam_navbar.dart';
import 'home_screen/widgets/brands_section.dart';
import 'home_screen/widgets/category_section.dart';
import 'home_screen/widgets/combo_offer.dart';
import 'home_screen/widgets/navbar.dart';
import 'home_screen/widgets/special_product_section.dart';
import 'home_screen/widgets/speciel_offer.dart';
import 'home_screen/widgets/swiper_section.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: false,
            backgroundColor: Colors.white,
            flexibleSpace: NavBar(), // your custom nav bar UI
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: 10),
                SwiperSection(),
                SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: CategorySection()),
                    SizedBox(width: 20),
                    Expanded(child: BrandsSection()),
                  ],
                ),
                SizedBox(height: 20),
                SpecialProductGrid(),
                SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: SpecialOffer()),
                    SizedBox(width: 20),
                    Expanded(child: ComboOffer()),
                  ],
                ),
                SizedBox(height: 20),
                AboutUs(),
                SizedBox(height: 100),
                BottamNavBar()

              ],
            ),
          ),
        ],
      ),
    );
  }
}
