import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_saurios/main.dart';
import 'package:trivia_saurios/providers/game_providers.dart';
import 'package:trivia_saurios/screens/game_screen.dart';

void main() {
  testWidgets('flujo desde inicio hasta primera pregunta respondida', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TriviaSauriosApp()));
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('SAURIOS'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('¡COMENZAR!'));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(GameScreen), findsOneWidget);
    expect(find.text('PREGUNTA 1 DE 5'), findsOneWidget);
    expect(find.byType(OptionTile), findsWidgets);

    await tester.tap(find.byType(OptionTile).first);
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.textContaining('SABÍAS'), findsOneWidget);
  });

  testWidgets('responder correctamente suma acierto', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TriviaSauriosApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    container.read(screenControllerProvider.notifier).openGame();
    await tester.pump(const Duration(milliseconds: 600));

    final game = container.read(gameControllerProvider)!;
    await tester.tap(
      find.text(game.current.options[game.current.correctIndex]),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(container.read(gameControllerProvider)!.score, 1);
  });
}
