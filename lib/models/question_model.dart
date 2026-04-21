class Question {
  final String questionText;
  final List<String> answers;

  const Question({required this.questionText, required this.answers});

  //function for shuffeling the position of the answers
  List<String> getShuffledAnswers(){
    //assigning the list of answers to a variable then shuffeling the variable so
    // that the arrangement of the original answers list remains the same for comparison purposes
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;

  }
}
