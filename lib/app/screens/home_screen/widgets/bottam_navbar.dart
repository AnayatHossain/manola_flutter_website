import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:manola_website/config/theme.dart';

class BottamNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFEF9ED),
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Top sections
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo & App download
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/manola_logo.svg',
                          height: 40,
                          color: AppTheme.primaryColor,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Perfume Chemical Industries PLC., established in 1974, is a pioneer in Bangladesh’s cosmetics and personal care industry. With over five decades of expertise, it has built a trusted reputation for high-quality, affordable products under the flagship brand “MANOLA.” Serving both B2B and B2C markets, the company addresses the needs of retail consumers, wholesalers, and institutions. Since inception, it has focused on continuous innovation and strict quality assurance—delivering effective, locally manufactured solutions that reflect evolving consumer preferences and future trends.",
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 16),
                        const Text("Stay connected with the community"),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/facebook.svg', height: 30),
                            const SizedBox(width: 8),
                            SvgPicture.asset('assets/icons/instagram.svg', height: 30),
                            const SizedBox(width: 8),
                            SvgPicture.asset('assets/icons/youtube.svg', height: 30),
                            const SizedBox(width: 8),
                            SvgPicture.asset('assets/icons/linkin.svg', height: 30),
                            const SizedBox(width: 8),
                            SvgPicture.asset('assets/icons/tiktok.svg', height: 30),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 32),

                  // Quick Links
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Quick Link", style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        ...["Upcoming Live Batch", "Free Courses", "Live Workshop", "Blog"]
                            .map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(item),
                        ))
                            .toList(),
                      ],
                    ),
                  ),

                  // Contacts
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Contacts", style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Row(
                          children: const [
                            Icon(Icons.email_outlined, size: 16),
                            SizedBox(width: 6),
                            Text("info@perfumechemical.com"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: const [
                            Icon(Icons.phone, size: 16),
                            SizedBox(width: 6),
                            Text("Phone: +880 1896-047242"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(Icons.location_on_outlined, size: 16),
                            SizedBox(width: 6),
                            Expanded(
                              child: Text("51, Central Road, Dhanmondi, Dhaka-1205"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Company
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Company", style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        ...[
                          "About Us",
                          "Company Policy",
                          "Refund Policy",
                          "Privacy Policy",
                          "Terms And Conditions"
                        ].map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(item),
                        ))
                            .toList(),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              const Divider(thickness: 1),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Design & Developed by Anayat Hossain.",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      "Copyright © 2025. All rights reserved.",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
