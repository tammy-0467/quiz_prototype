import 'package:flutter/material.dart';
import 'package:quiz_app/questions_summary.dart';
import 'package:google_fonts/google_fonts.dart';

import 'data/questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.reset,
  });

  //
  final List<String> chosenAnswers;
  final void Function()? reset;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    //create a hash map of correct answers and user answers for all questions
    for (var i = 0; i < chosenAnswers.length; i++) {
      //populate the summary list everytime the chosenAnswers list increases
      summary.add({
        'question_index': i,
        'question': question[i].questionText,
        'correct_answer': question[i].answers[0],
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = question.length;
    // create a variable used to determine the total number of answers a user got correctly
    final numCorrectQuestions = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "You got $numCorrectQuestions out of $numTotalQuestions questions correct",
              style: GoogleFonts.lato(
                color: const Color.fromARGB(255, 230, 200, 253),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,),
            SizedBox(height: 30),
            //call the questions summary page and pass the summaryData objects it requires
            QuestionsSummary(summaryData),
            SizedBox(height: 30),
            TextButton.icon(
              icon: Icon(Icons.lock_reset, size: 30, color: Colors.white),
              onPressed: reset,
              label: Text(
                "Restart Quiz",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
