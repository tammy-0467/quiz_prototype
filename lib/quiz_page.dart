import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/start_page.dart';


//this page's state is above the start screen, questions screen & result screen in the state management path
// all essential data passes through this page
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {

  //variable for storing an array of chosen answers
  List<String> selectedAnswers = [];

  //initializing the start screen as the first active screen of the app
  var activeScreen = 'start-screen';


  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer){
    selectedAnswers.add(answer);
    //when the selected answers are equal to the total questions switch to the result screens
    if (selectedAnswers.length == question.length){
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  // a function to empty the selected answers list and go back to the first question once the user restarts the quiz
  void resetAnswer (){
    selectedAnswers = [];
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    //variable responsible for holding the values for current screens
    Widget screenWidget = StartPage(startQuiz: switchScreen);
   if (activeScreen == 'questions-screen') {
     screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
   }

   if (activeScreen == 'results-screen'){
     //pass the list of selected answers to the result screen for comparison purposes
     screenWidget = ResultsScreen(chosenAnswers: selectedAnswers, reset: resetAnswer);
   }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 78, 13, 151),
                Color.fromARGB(255, 107, 15, 168),
              ],
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
