import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:manola_website/app/screens/main_screen.dart';

import '../config/theme.dart';

class ManolaWebsite extends StatefulWidget {
  const ManolaWebsite({super.key});

  @override
  State<ManolaWebsite> createState() => _ManolaWebsiteState();
}

class _ManolaWebsiteState extends State<ManolaWebsite> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.green,
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(
          bodyMedium: GoogleFonts.hindSiliguri(
            color: Colors.black,
          ),
        ),
      ),
      home: MainScreen(),
    );
  }
}
