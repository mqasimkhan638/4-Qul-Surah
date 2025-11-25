import 'package:flutter/material.dart';
import 'package:qul_surah/ads/openad.dart';
import 'package:qul_surah/widgets/reusable_previous_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../widgets/reusable_buttons.dart';
import '../../widgets/reusable_text.dart';
import 'onboard_screen_2.dart';

class OnboardScreen1 extends StatefulWidget {
  const OnboardScreen1({super.key});

  @override
  State<OnboardScreen1> createState() => _OnboardScreen1State();
}

class _OnboardScreen1State extends State<OnboardScreen1> {
  @override
  void initState() {
    AppOpenAdManager().loadShowAd();
    super.initState();
    // Auto-navigate after 5 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardScreen2(),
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
                        builder: (context) => const OnboardScreen2(),
                      ),
                    );
                  },
                ),
              ),
            ),
            Center(
              child: SizedBox(
                height: 445,
                width: screenSize.width * 0.95,
                child: const Center(
                  child: Image(image: AssetImage("assets/4qul_img.png")),
                ),
              ),
            ),
            const Center(
              child: ReusableText(
                text: 'Recite the 4 Qul Of Islam',
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: ReusableText(
                text:
                    'Four powerful chapters from the Quran that\n bring peace, protection, and a reminder of the One True Creator. ',
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: AnimatedSmoothIndicator(
                activeIndex: 0, // Current screen index
                count: 4, // Total onboard screens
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
                      fontSize: 16,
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
                            builder: (context) => const OnboardScreen2(),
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
