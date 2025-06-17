import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:diverse_dream/presentation/quiz/cubit/quiz_state.dart';
import 'package:flutter/material.dart';

import '../../../model/questions.dart';
import '../../data/services/openAiServices.dart';
import '../../utils/config.dart';

// Cubit for handling Quiz Logic
class QuizCubit extends Cubit<QuizState> {
  final String story;
  final String characterAge;
  final String language;
  int score = 0;

  QuizCubit(this.story, this.characterAge, this.language)
      : super(QuizLoading());

  void loadQuestions() async {
    // final openAI = OpenAIService(apiKey: openApiKey);
    final openAI = OpenAIService(apiKey: openApiKey);
    String quizQuestions =
        await openAI.generateQuizQuestions(story, characterAge, language);

    List<Question> questions = parseQuestions(quizQuestions);

    emit(QuizLoaded(questions: questions, currentIndex: 0));
  }

  List<Question> parseQuestions(String jsonString) {
    // Remove potential Markdown artifacts like triple backticks (` ```json `)
    try {
      jsonString = jsonString.trim();
      jsonString = jsonString.replaceAll(RegExp(r'```json|```'), '');

      // Decode the cleaned JSON string
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);
      final List<dynamic> questionsJson = jsonData['questions'];

      return questionsJson.map((q) => Question.fromJson(q)).toList();
    } catch (e) {
      debugPrint('Error parsing questions: $e');
      return [];
    }
  }

  void selectAnswer(String answer) {
    final state = this.state;
    if (state is QuizLoaded) {
      bool isCorrect =
          state.questions[state.currentIndex].correctAnswer == answer;
      if (isCorrect) {
        score++;
      }
      emit(state.copyWith(
          selectedAnswer: answer, isCorrect: isCorrect, score: score));
    }
  }

  void nextQuestion() {
    final state = this.state;

    if (state is QuizLoaded) {
      if (state.currentIndex < state.questions.length - 1) {
        emit(state.copyWith(
            currentIndex: state.currentIndex + 1,
            selectedAnswer: null,
            isCorrect: null));
      } else {
        // Emit final score when quiz is completed
        emit(QuizLoaded(
            questions: state.questions,
            currentIndex: state.currentIndex,
            selectedAnswer: null,
            isCorrect: null,
            score: score));
      }
    }
  }

  void previousQuestion() {
    final state = this.state;
    if (state is QuizLoaded) {
      emit(state.copyWith(currentIndex: state.currentIndex - 1));
    }
  }
}
