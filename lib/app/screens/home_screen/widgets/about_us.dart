import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../config/theme.dart';
import '../../../../data/data.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(24),
        margin: EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade400),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 10,
              offset: Offset(0, 6),
            )
          ],
        ),
        constraints: BoxConstraints(maxWidth: 1850),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left Text Section
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Heading
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                      children: [
                        TextSpan(text: "Bangladesh Learns "),
                        TextSpan(
                          text: "Live ",
                          style: TextStyle(color: Colors.red),
                        ),
                        WidgetSpan(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child:
                            Icon(Icons.circle, size: 12, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Upgrade your future through Skill Development",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 24),

                  // Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFD131),
                      foregroundColor: Colors.black,
                      padding:
                      EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Learn More",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),

                  // Brand Logos
                  Text(
                    "10000+ Graduates are working in various local and global companies:",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 16),
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    children: brands.map((brand) {
                      return SizedBox(
                        height: 40,
                        child: brand["image"]!.endsWith(".svg")
                            ? SvgPicture.asset(
                          brand["image"]!,
                          color: AppTheme.primaryColor,
                        )
                            : Image.asset(
                          brand["image"]!,
                          fit: BoxFit.contain,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            SizedBox(width: 24),

            // Right Image Section
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset("assets/images/about.png"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
