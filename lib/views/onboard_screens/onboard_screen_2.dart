import 'package:flutter/material.dart';
import 'package:qul_surah/views/onboard_screens/onboard_screen_3.dart';
import '../../widgets/reusable_buttons.dart';
import '../../widgets/reusable_previous_button.dart';
import '../../widgets/Reusable_Text.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardScreen2 extends StatefulWidget {
  const OnboardScreen2({super.key});

  @override
  State<OnboardScreen2> createState() => _OnboardScreen2State();
}

class _OnboardScreen2State extends State<OnboardScreen2> {
  @override
  void initState() {
    super.initState();
    // Auto-navigate after 5 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardScreen3(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/background_image.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0, top: 5),
              child: SafeArea(
                child: ReusableTextButton(
                  text: "Skip",
                  textColor: Colors.black,
                  backgroundColor: Colors.white,
                  fontSize: 14,
                  width: 94,
                  height: 27,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardScreen3(),
                      ),
                    );
                  },
                ),
              ),
            ),
            Center(
              child: SizedBox(
                height: 420,
                width: screenSize.width * 0.95,
                child: const Center(
                  child: Image(image: AssetImage("assets/screen_2.gif")),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: ReusableText(
                text: 'Listening the 4 Qul of Islam\n With Translation',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            const Center(
              child: ReusableText(
                text:
                    "Listening to the Qul is not just hearing the\n words, it's embracing the essence of faith \nin every breath",
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            // Smooth Page Indicator
            const Center(
              child: AnimatedSmoothIndicator(
                activeIndex: 1, // Screen 2 = index 1
                count: 4, // Total number of onboard screens
                effect: WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: Colors.white,
                  dotColor: Colors.white54,
                ),
              ),
            ),
            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: PreviousButton(
                      text: "Previous",
                      color: Colors.white,
                      fontSize: 13,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  Flexible(
                    child: ReusableTextButton(
                      text: "Next",
                      textColor: Colors.black,
                      backgroundColor: Colors.white,
                      fontSize: 14,
                      width: 94,
                      height: 27,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const OnboardScreen3(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
