import 'package:flutter_bloc/flutter_bloc.dart';
import 'state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(QuizInitialState());

    int currentIndex =0;
    int score=0;

    final List<Map<String, dynamic>> questions = [
    {
      'question': 'What is the capital of Egypt?',
      'options': ['Alexandria', 'Cairo', 'Giza', 'Aswan'],
      'correctIndex': 1,
    },
    {
      'question': 'What is the capital of Saudi Arabia?',
      'options': ['Jeddah', 'Mecca', 'Riyadh', 'Dammam'],
      'correctIndex': 2,
    },
    {
      'question': 'What is the capital of France?',
      'options': ['Paris', 'Marseille', 'Lyon', 'Nice'],
      'correctIndex': 0,
    },
    {
      'question': 'What is the capital of Japan?',
      'options': ['Osaka', 'Kyoto', 'Hiroshima', 'Tokyo'],
      'correctIndex': 3,
    },
  ];

  void startQuiz() {
    currentIndex = 0;
    score = 0;
    _emitQuestion();
  }

  void answerQuestion(int selectedIndex) async {

    final correctIndex = questions[currentIndex]['correctIndex'];
    if (selectedIndex == correctIndex) {
      score++;
    }

emit(QuizQuestionState(
      currentQuestion: questions[currentIndex],
      questionIndex: currentIndex + 1,
      totalQuestions: questions.length,
      selectedIndex: selectedIndex,
      isAnswered: true,
    ));

    await Future.delayed(const Duration(milliseconds: 500));

    if (currentIndex + 1 < questions.length) {
      currentIndex++;
      _emitQuestion();
    }else {
      emit(QuizFinishedState(
        userScore: score,
        totalQuestions: questions.length,
      ));
    }
  }

  void _emitQuestion() {
    emit(QuizQuestionState(
      currentQuestion: questions[currentIndex],
      questionIndex: currentIndex + 1,
      totalQuestions: questions.length,
      selectedIndex: null,
      isAnswered: false,
    ));
  }
}