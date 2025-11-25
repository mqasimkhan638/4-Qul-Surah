import 'package:flutter/material.dart';
import 'package:qul_surah/widgets/reusable_text.dart';

class RateUsPopup extends StatefulWidget {
  const RateUsPopup({super.key});

  @override
  State<RateUsPopup> createState() => _RateUsPopupState();
}

class _RateUsPopupState extends State<RateUsPopup> {
  int selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Colors.blue, width: 3),
      ),
      child: Container(
        //height: screenSize.height-50,
        width: screenSize.width - 10,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ReusableText(
              text: "How was Your experience with us?",
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(
                0xFF926608,
              ),
              //  textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const ReusableText(
              text: "Please rate us 5 stars if you enjoy\nour app",
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(
                0xFF6A6161,
              ),
              // textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedRating = index + 1;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      index < selectedRating ? Icons.star : Icons.star_border,
                      size: 35,
                      color: const Color(0xFFB8860B),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

// To show the popup, use:
// showDialog(
//   context: context,
//   builder: (context) => const RateUsPopup(),
// );
