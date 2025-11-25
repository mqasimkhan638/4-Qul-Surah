import 'package:flutter/material.dart';
import 'package:qul_surah/views/onboard_screens/onboard_screen_4.dart';
import '../../widgets/reusable_buttons.dart';
import '../../widgets/reusable_previous_button.dart';
import '../../widgets/Reusable_Text.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardScreen3 extends StatefulWidget {
  const OnboardScreen3({super.key});

  @override
  State<OnboardScreen3> createState() => _OnboardScreen3State();
}

class _OnboardScreen3State extends State<OnboardScreen3> {
  @override
  void initState() {
    super.initState();
    // Auto-navigate after 5 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardScreen4(),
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
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardScreen4(),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(
              height: 400,
              width: screenSize.width * 0.95,
              child: const Center(
                child: Image(image: AssetImage("assets/screen_3.gif")),
              ),
            ),
            const Center(
              child: ReusableText(
                text: 'Translation in Multiple \nLanguage',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            const Center(
              child: ReusableText(
                text:
                    "Translation bridges cultures, turning words into a universal language that connects us all",
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            // Smooth Page Indicator
            const Center(
              child: AnimatedSmoothIndicator(
                activeIndex: 2, // Screen 3 = index 2
                count: 4, // Total onboarding screens
                effect: WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: Colors.white,
                  dotColor: Colors.white54,
                ),
              ),
            ),
            const SizedBox(height: 60),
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
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const OnboardScreen4(),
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
