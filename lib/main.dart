import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers/game_providers.dart';
import 'screens/about_screen.dart';
import 'screens/game_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const ProviderScope(child: TriviaSauriosApp()));
}

class TriviaSauriosApp extends StatelessWidget {
  const TriviaSauriosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trivia Saurios Marinos',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const RootRouter(),
    );
  }
}

class RootRouter extends ConsumerWidget {
  const RootRouter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screen = ref.watch(screenControllerProvider);
    Widget activeScreen;
    switch (screen) {
      case AppScreen.home:
        activeScreen = const HomeScreen(key: ValueKey(AppScreen.home));
      case AppScreen.game:
        activeScreen = const GameScreen(key: ValueKey(AppScreen.game));
      case AppScreen.about:
        activeScreen = const AboutScreen(key: ValueKey(AppScreen.about));
    }
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: activeScreen,
    );
  }
}
