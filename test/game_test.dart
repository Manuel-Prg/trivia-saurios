import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_saurios/providers/game_providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('genera rondas de 5 preguntas únicas con opciones barajadas', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(screenControllerProvider.notifier).openGame();

    final game = container.read(gameControllerProvider);
    expect(game, isNotNull);
    expect(game!.questions, hasLength(5));
    expect(game.questions.map((r) => r.question.id).toSet(), hasLength(5));
    for (final round in game.questions) {
      expect(round.options.length, round.question.options.length);
      expect(round.options.toSet(), round.question.options.toSet());
      expect(
        round.options[round.correctIndex],
        round.question.options[round.question.correctIndex],
      );
    }
  });

  test('responder todo correcto completa la ronda con 5 aciertos', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(screenControllerProvider.notifier).openGame();
    final controller = container.read(gameControllerProvider.notifier);

    for (var i = 0; i < GameController.questionsPerRound; i++) {
      final game = container.read(gameControllerProvider)!;
      expect(game.revealed, isFalse);
      controller.selectOption(game.current.correctIndex);
      controller.goNext();
    }

    final finalState = container.read(gameControllerProvider)!;
    expect(finalState.completed, isTrue);
    expect(finalState.score, GameController.questionsPerRound);
  });

  test('fallar una respuesta no suma puntos y avanza', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(screenControllerProvider.notifier).openGame();
    final controller = container.read(gameControllerProvider.notifier);

    final game = container.read(gameControllerProvider)!;
    final wrongIndex =
        (game.current.correctIndex + 1) % game.current.options.length;
    controller.selectOption(wrongIndex);
    controller.goNext();

    final afterAnswer = container.read(gameControllerProvider)!;
    expect(afterAnswer.score, 0);
    expect(afterAnswer.currentIndex, 1);
    expect(afterAnswer.revealed, isFalse);
  });

  test('goHome reinicia el estado del juego', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(screenControllerProvider.notifier).openGame();
    expect(container.read(gameControllerProvider), isNotNull);

    container.read(screenControllerProvider.notifier).goHome();

    expect(container.read(gameControllerProvider), isNull);
    expect(container.read(screenControllerProvider), AppScreen.home);
  });
}
