import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qul_surah/ads/adscontroller.dart';
import 'package:qul_surah/main.dart';
import 'package:qul_surah/views/home/home_screen.dart';
import 'package:qul_surah/widgets/reusable_buttons.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    final ads = context.read<GetAds>();
    // Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background image
          const Positioned.fill(
            child: Image(
              image: AssetImage("assets/Main_screen_pic.png"),
              fit: BoxFit.cover,
            ),
          ),

          // Semi-transparent overlay (optional for readability)
          // ignore: deprecated_member_use
          //Container(color: Colors.black),

          // Start Button (Positioned)
          Positioned(
            bottom: 150, // distance from bottom
            right: 50,
            left: 50, // distance from right
            child: ReusableTextButton(
              text: "Start",
              textColor: const Color(0xFFFAC206),
              backgroundColor: Colors.transparent,
              fontSize: 32,
              fontWeight: FontWeight.w500,
              onPressed: () {
                ads.showstartint(onAdDismissed: () {});
                analytics.logEvent(
                  name: 'start_button_clicked',
                  parameters: {
                    'date': DateTime.now().toString(),
                    'action': 'click',
                  },
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
