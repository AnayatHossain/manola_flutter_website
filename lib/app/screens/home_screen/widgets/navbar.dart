import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:manola_website/config/theme.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Color(0xFF1C1C2B),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Row(
          children: [
            // Logo + Location (Grouped)
            SizedBox(
              height: 48, // Match with AppBar or parent height
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center, // Center vertically
                children: [
                  SvgPicture.asset(
                    'assets/icons/manola_logo.svg',
                    height: 30,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(width: 24),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center, // 👈 Center inside Column
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.location_on_outlined,
                              color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            "Deliver to",
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        "Mirpur 2, Dhaka",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),



            const SizedBox(width: 24),

            // Search Bar
            Expanded(
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF2B2B3C),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    // Dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: 'All Category',
                          dropdownColor: Colors.grey[900],
                          icon: const Icon(Icons.arrow_drop_down, color: Colors.white, size: 20),
                          style: const TextStyle(color: Colors.white, fontSize: 13),
                          onChanged: (value) {},
                          items: ['All Category', 'Men', 'Women']
                              .map((item) => DropdownMenuItem(
                            value: item,
                            child: Text(item),
                          ))
                              .toList(),
                        ),
                      ),
                    ),

                    // Divider
                    const VerticalDivider(
                      color: Colors.white24,
                      thickness: 2,
                      width: 24,
                    ),

                    // Search input
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: 'Search product here..',
                            hintStyle: TextStyle(color: Colors.white54),
                            border: InputBorder.none,
                            isCollapsed: true,
                          ),
                        ),
                      ),
                    ),

                    // Search Button – no gap
                    Container(
                      height: 60,
                      width: 60,
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),




            const SizedBox(width: 20),

            // Cart Icon with Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.shopping_bag_outlined,
                      color: Colors.white),
                ),
                const Positioned(
                  right: 6,
                  top: 2,
                  child: CircleAvatar(
                    radius: 7,
                    backgroundColor: AppTheme.primaryColor,
                    child: Text(
                      '1',
                      style: TextStyle(fontSize: 9, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {},
                  icon:  Icon(Icons.notifications_none, color: Colors.white),
                ),
                const Positioned(
                  right: 6,
                  top: 2,
                  child: CircleAvatar(
                    radius: 7,
                    backgroundColor: AppTheme.primaryColor,
                    child: Text(
                      '1',
                      style: TextStyle(fontSize: 9, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            // Notification Icon


            const SizedBox(width: 12),

            // Divider
            Container(height: 28, width: 1, color: Colors.white30),

            const SizedBox(width: 20),

            // Profile Avatar + Dropdown
            Row(
              children: const [
                CircleAvatar(
                  radius: 14,
                  backgroundImage: AssetImage("assets/images/profile.JPG"),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_drop_down, color: Colors.white),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}
