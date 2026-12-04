import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/questions_data.dart';
import '../models/question.dart';

enum AppScreen { home, game, about }

class RoundQuestion {
  const RoundQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final Question question;
  final List<String> options;
  final int correctIndex;
}

class GameState {
  const GameState({
    required this.questions,
    required this.currentIndex,
    required this.score,
    this.selectedOption,
    this.completed = false,
  });

  final List<RoundQuestion> questions;
  final int currentIndex;
  final int score;
  final int? selectedOption;
  final bool completed;

  bool get revealed => selectedOption != null;
  RoundQuestion get current => questions[currentIndex];
  bool get isLastQuestion => currentIndex == questions.length - 1;
}

class GameController extends Notifier<GameState?> {
  static const int questionsPerRound = 5;

  final Random _random = Random();

  @override
  GameState? build() => null;

  void startRound() {
    final pool = [...kQuestions]..shuffle(_random);
    final rounds = pool.take(questionsPerRound).map(_buildRound).toList();
    state = GameState(questions: rounds, currentIndex: 0, score: 0);
  }

  RoundQuestion _buildRound(Question question) {
    final indices = <int>[for (var i = 0; i < question.options.length; i++) i]
      ..shuffle(_random);
    return RoundQuestion(
      question: question,
      options: [for (final i in indices) question.options[i]],
      correctIndex: indices.indexOf(question.correctIndex),
    );
  }

  void selectOption(int optionIndex) {
    final current = state;
    if (current == null || current.revealed) return;
    final isCorrect = optionIndex == current.current.correctIndex;
    state = GameState(
      questions: current.questions,
      currentIndex: current.currentIndex,
      score: current.score + (isCorrect ? 1 : 0),
      selectedOption: optionIndex,
    );
  }

  void goNext() {
    final current = state;
    if (current == null || !current.revealed) return;
    if (current.isLastQuestion) {
      state = GameState(
        questions: current.questions,
        currentIndex: current.currentIndex,
        score: current.score,
        selectedOption: current.selectedOption,
        completed: true,
      );
      return;
    }
    state = GameState(
      questions: current.questions,
      currentIndex: current.currentIndex + 1,
      score: current.score,
    );
  }

  void reset() {
    state = null;
  }
}

final gameControllerProvider = NotifierProvider<GameController, GameState?>(
  GameController.new,
);

class ScreenController extends Notifier<AppScreen> {
  @override
  AppScreen build() => AppScreen.home;

  void openGame() {
    ref.read(gameControllerProvider.notifier).startRound();
    state = AppScreen.game;
  }

  void goHome() {
    ref.read(gameControllerProvider.notifier).reset();
    state = AppScreen.home;
  }

  void openAbout() {
    ref.read(gameControllerProvider.notifier).reset();
    state = AppScreen.about;
  }
}

final screenControllerProvider = NotifierProvider<ScreenController, AppScreen>(
  ScreenController.new,
);
