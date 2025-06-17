import 'package:equatable/equatable.dart';

import '../../../model/questions.dart';

// States for Quiz
abstract class QuizState extends Equatable {
  @override
  List<Object> get props => [];
}

class QuizLoading extends QuizState {}

class QuizLoaded extends QuizState {
  final List<Question> questions;
  final int currentIndex;
  final String? selectedAnswer;
  final bool? isCorrect;
  final int score;

  QuizLoaded(
      {required this.questions,
      required this.currentIndex,
      this.selectedAnswer,
      this.isCorrect,
      this.score = 0});

  QuizLoaded copyWith(
      {int? currentIndex,
      String? selectedAnswer,
      bool? isCorrect,
      int? score}) {
    return QuizLoaded(
      questions: questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedAnswer: selectedAnswer,
      isCorrect: isCorrect,
      score: score ?? this.score,
    );
  }

  @override
  List<Object> get props => [
        questions,
        currentIndex,
        selectedAnswer ?? '',
        isCorrect ?? false,
        score
      ];
}
