abstract class QuizState {}

class QuizInitialState extends QuizState {}

class QuizQuestionState extends QuizState {

  final Map<String, dynamic> currentQuestion;
  final int questionIndex;
  final int totalQuestions;
  final int? selectedIndex;
  final bool isAnswered;

  QuizQuestionState({

    required this.currentQuestion,
    required this.questionIndex,
    required this.totalQuestions,
    this.selectedIndex,
    this.isAnswered = false,

});
}

class QuizFinishedState extends QuizState {
  final int userScore; 
  final int totalQuestions;

  QuizFinishedState({
    required this.userScore,
    required this.totalQuestions,
  });
}