import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/widgets/custom_button.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  // set the current question index to 0
  int currentQuestionIndex = 0;

  void answerQuestion(String selectAnswer) {
    //whenever an answer is selected, increase the current question index
    //in turn updating the UI elements
    widget.onSelectAnswer(selectAnswer);
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = question[currentQuestionIndex];
    return Container(
      margin: EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            //get the text of the current question
            currentQuestion.questionText,
            style: GoogleFonts.lato(color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),

          //iterate through the questions list upon pressing the button, shuffle the position of the answers
          ...currentQuestion.getShuffledAnswers().map((answer) {
            return CustomButton(
              onPressed: () {
                answerQuestion(answer);
              },
              answerText: answer,
            );
          }),
        ],
      ),
    );
  }
}
