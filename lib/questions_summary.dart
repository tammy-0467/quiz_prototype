import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(this.summaryData, {super.key});


  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    //create a variable to check if user choose the correct answer
    bool isCorrect;
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          //create a data object that is used to access the data objects defined in the result screen
          children: summaryData.map((data) {
            //compare user's answer to the correct answer
            if (data['user_answer'] == data['correct_answer']) {
              isCorrect = true;
            } else {
              isCorrect = false;
            }
            return Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 50.0),
                  child: CircleAvatar(
                    //indicate correct answer through colour
                    backgroundColor: isCorrect
                        ? const Color.fromARGB(255, 150, 198, 241)
                        : Color.fromARGB(255, 249, 133, 241),
                    child: Text(
                      ((data['question_index'] as int) + 1).toString(),
                      style: GoogleFonts.lato(),
                    ),
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['question'] as String,
                          style: GoogleFonts.lato(
                            color: Color.fromARGB(255, 230, 200, 253),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          data['user_answer'] as String,
                          style: GoogleFonts.lato(
                            //indicate correct answer through colour
                            color: isCorrect
                                ? const Color.fromARGB(255, 150, 198, 241)
                                : Color.fromARGB(255, 249, 133, 241),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          data['correct_answer'] as String,
                          style: GoogleFonts.lato(color: Color.fromARGB(255, 150, 198, 241)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
