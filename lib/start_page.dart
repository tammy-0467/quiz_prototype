import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/quiz_page.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key, required this.startQuiz});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/quiz-logo.png',
              color: Color.fromARGB(194, 255, 255, 255),
              height: 250,
            ),
            SizedBox(height: 40),

            Text(
              "Learn Flutter the fun way!",
              style: GoogleFonts.lato(color: Colors.white),
            ),
            SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () {
                startQuiz();
              },
              label: Text("Start Quiz", style: GoogleFonts.lato(color: Colors.white)),
              icon: Icon(Icons.arrow_right_alt, color: Colors.white),
              style: ButtonStyle(
                side: WidgetStatePropertyAll(BorderSide(color: Colors.white)),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      );

  }
}
