import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qul_surah/views/home/exitpopup.dart';
import 'package:qul_surah/views/home/rateuspopup.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 150),
      child: Drawer(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50),
            bottomRight: Radius.circular(50),
          ),
        ),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFFB300), // bright orange top
                Color(0xFF6B3E00), // dark brownish bottom
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 60),
                decoration: const BoxDecoration(color: Colors.white),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        "assets/qul_urdu.png",
                        width: 84,
                        height: 117,
                        fit: BoxFit.contain,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 45, bottom: 20),
                        child: Text(
                          '4',
                          style: GoogleFonts.sawarabiMincho(
                            fontSize: 64,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            height: 1.0,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 🔹 Drawer items
              _drawerItem(Icons.lock_outline, "Privacy Policy", () {}),
              _drawerItem(Icons.share_outlined, "Share app", () {}),
              _drawerItem(Icons.thumb_up_alt_outlined, "Rate Us", () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const RateUsPopup()));
              }),
              _drawerItem(Icons.feedback_outlined, "Feedback", () {}),
              _drawerItem(Icons.exit_to_app_outlined, "Exit", () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const ExitPopup()));
              }),
              const Spacer(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Drawer item builder
  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 24),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
