import 'package:flutter/material.dart';
import 'package:qul_surah/views/onboard_screens/onboard_screen_1.dart';
import '../../widgets/reusable_buttons.dart';
import '../../widgets/reusable_previous_button.dart';
import '../../widgets/Reusable_Text.dart';
import '../main_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardScreen4 extends StatefulWidget {
  const OnboardScreen4({super.key});

  @override
  State<OnboardScreen4> createState() => _OnboardScreen4State();
}

class _OnboardScreen4State extends State<OnboardScreen4> {
  @override
  void initState() {
    super.initState();
    // Auto-navigate after 5 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardScreen1(),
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
                        builder: (context) => const MainScreen(),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 300),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 30,
                  width: 30,
                  child: Center(
                    child: Image(image: AssetImage("assets/Adfree.png")),
                  ),
                ),
                SizedBox(width: 20),
                Center(
                  child: ReusableText(
                    text: 'Enjoy Adfree Application without\n advertisementse',
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 30,
                  width: 30,
                  child: Center(
                    child: Image(image: AssetImage("assets/Offline.png")),
                  ),
                ),
                SizedBox(width: 20),
                ReusableText(
                  text: 'Enjoy Offline Application without \n internet',
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Flexible(
                    child: ReusableTextButton(
                      text: "Continue with ads",
                      textColor: Colors.black,
                      backgroundColor: Colors.yellow,
                      fontSize: 15,
                      width: 134,
                      height: 27,
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 20),
                  Flexible(
                    child: ReusableTextButton(
                      text: "Purchase",
                      textColor: Colors.black,
                      backgroundColor: Colors.white,
                      fontSize: 13,
                      width: 134,
                      height: 27,
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
            // Smooth Page Indicator
            const Center(
              child: AnimatedSmoothIndicator(
                activeIndex: 3, // Screen 4 = index 3
                count: 4,
                effect: WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: Colors.white,
                  dotColor: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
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
                SizedBox(width: screenSize.width * 0.44),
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
                          builder: (context) => const MainScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
