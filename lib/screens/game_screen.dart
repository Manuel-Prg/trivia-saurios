import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/game_providers.dart';
import '../services/sound_service.dart';
import '../theme/app_theme.dart';
import '../widgets/decorations.dart';

enum OptionState { idle, correct, wrong, dim }

class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider);
    if (game == null) {
      return Scaffold(
        body: OceanBackground(
          child: Center(
            child: GlossyButton(
              label: 'Volver al inicio',
              icon: Icons.home_rounded,
              onPressed: () =>
                  ref.read(screenControllerProvider.notifier).goHome(),
            ),
          ),
        ),
      );
    }
    return Scaffold(
      body: OceanBackground(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          child: game.completed
              ? const _ResultsView(key: ValueKey('results'))
              : const _QuizView(key: ValueKey('quiz')),
        ),
      ),
    );
  }
}

class _QuizView extends ConsumerWidget {
  const _QuizView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider)!;
    final s = sc(context, 1);
    return Column(
      children: [
        _QuizHeader(game: game),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 28 * s, vertical: 6 * s),
          child: Stack(
            children: [
              Container(
                height: 12 * s,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: Colors.white.withValues(alpha: 0.08),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.10),
                  ),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(
                    end:
                        (game.currentIndex + (game.revealed ? 1 : 0)) /
                        game.questions.length,
                  ),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: value,
                    child: Container(
                      height: 12 * s,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: const LinearGradient(
                          colors: [AppColors.teal, AppColors.tealLight],
                        ),
                        boxShadow: AppGlows.tealGlow(s, alpha: 0.35),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16 * s, horizontal: 32 * s),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 720 * s),
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(right: 8 * s),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 350),
                          transitionBuilder: (child, animation) =>
                              FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0.06, 0),
                                    end: Offset.zero,
                                  ).animate(animation),
                                  child: child,
                                ),
                              ),
                          child: _QuestionBlock(
                            key: ValueKey(game.currentIndex),
                            game: game,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.centerRight,
                  child: game.revealed
                      ? _RevealPanel(
                          key: ValueKey(game.currentIndex),
                          fact: game.current.question.fact,
                          isLast: game.isLastQuestion,
                          onNext: () => ref
                              .read(gameControllerProvider.notifier)
                              .goNext(),
                        )
                      : const SizedBox(width: 0),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RevealPanel extends StatelessWidget {
  const _RevealPanel({
    super.key,
    required this.fact,
    required this.isLast,
    required this.onNext,
  });

  final String fact;
  final bool isLast;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return SizedBox(
      width: 380 * s,
      child: Padding(
        padding: EdgeInsets.only(left: 24 * s, bottom: 4 * s),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(child: _FactPanel(fact: fact)),
            ),
            SizedBox(height: 16 * s),
            GlossyButton(
              label: isLast ? 'VER RESULTADOS' : 'SIGUIENTE',
              icon: isLast ? Icons.flag_rounded : Icons.arrow_forward_rounded,
              fontSize: 18,
              verticalPadding: 14,
              horizontalPadding: 30,
              accent: AppColors.teal,
              foreground: Colors.white,
              onPressed: onNext,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizHeader extends ConsumerWidget {
  const _QuizHeader({required this.game});

  final GameState game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = sc(context, 1);
    return Padding(
      padding: EdgeInsets.fromLTRB(16 * s, 14 * s, 20 * s, 12 * s),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Salir de la trivia',
            onPressed: () =>
                ref.read(screenControllerProvider.notifier).goHome(),
            icon: Icon(Icons.close_rounded, size: 28 * s),
          ),
          Expanded(
            child: Center(
              child: Text(
                'PREGUNTA ${game.currentIndex + 1} DE ${game.questions.length}',
                style: TextStyle(
                  color: AppColors.foam.withValues(alpha: 0.9),
                  fontSize: 16 * s,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 8 * s),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.55)),
              boxShadow: AppGlows.goldGlow(s, alpha: 0.18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star_rounded, color: AppColors.gold, size: 18 * s),
                SizedBox(width: 8 * s),
                Text(
                  '${game.score} aciertos',
                  style: TextStyle(
                    color: AppColors.cream,
                    fontSize: 14 * s,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionBlock extends ConsumerWidget {
  const _QuestionBlock({super.key, required this.game});

  final GameState game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = sc(context, 1);
    final round = game.current;
    final card = Container(
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(24 * s),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.22),
          width: 2 * s,
        ),
        boxShadow: AppGlows.goldGlow(s, alpha: 0.16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24 * s),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 8 * s, color: AppColors.gold),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(26 * s),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'PREGUNTA ${game.currentIndex + 1}',
                        style: TextStyle(
                          color: AppColors.tealDark.withValues(alpha: 0.75),
                          fontSize: 14 * s,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 10 * s),
                      Text(
                        round.question.prompt,
                        style: TextStyle(
                          color: AppColors.ink,
                          fontSize: 30 * s,
                          height: 1.3,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        card,
        SizedBox(height: 20 * s),
        for (var i = 0; i < round.options.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: 14 * s),
            child: OptionTile(
              index: i,
              text: round.options[i],
              state: _stateFor(game, i),
              enabled: !game.revealed,
              onTap: () {
                if (i == round.correctIndex) {
                  SoundService.instance.playCorrect();
                } else {
                  SoundService.instance.playWrong();
                }
                ref.read(gameControllerProvider.notifier).selectOption(i);
              },
            ),
          ),
      ],
    );
  }

  OptionState _stateFor(GameState game, int index) {
    if (!game.revealed) return OptionState.idle;
    if (index == game.current.correctIndex) return OptionState.correct;
    if (index == game.selectedOption) return OptionState.wrong;
    return OptionState.dim;
  }
}

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.index,
    required this.text,
    required this.state,
    required this.enabled,
    required this.onTap,
  });

  final int index;
  final String text;
  final OptionState state;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    final letter = String.fromCharCode(65 + index);
    Color bg;
    Color accent;
    List<BoxShadow> shadows;
    var opacity = 1.0;
    Widget trailing = const SizedBox.shrink();
    switch (state) {
      case OptionState.correct:
        bg = AppColors.moss;
        accent = AppColors.cream;
        shadows = AppGlows.greenGlow(s);
        trailing = Icon(
          Icons.check_circle_rounded,
          color: Colors.white,
          size: 28 * s,
        );
      case OptionState.wrong:
        bg = AppColors.coral;
        accent = AppColors.cream;
        shadows = AppGlows.coralGlow(s);
        trailing = Icon(
          Icons.cancel_rounded,
          color: Colors.white,
          size: 28 * s,
        );
      case OptionState.dim:
        bg = AppColors.tealBg.withValues(alpha: 0.12);
        accent = AppColors.tealLight.withValues(alpha: 0.35);
        shadows = const [];
        opacity = 0.4;
      case OptionState.idle:
        bg = Colors.white.withValues(alpha: 0.94);
        accent = AppColors.tealDark;
        shadows = AppGlows.card(s);
    }
    return Opacity(
      opacity: opacity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18 * s),
          boxShadow: shadows,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(18 * s),
            border: Border.all(
              color: state == OptionState.idle
                  ? Colors.black.withValues(alpha: 0.15)
                  : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(18 * s),
              onTap: enabled ? onTap : null,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18 * s),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(width: 7 * s, color: accent),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20 * s,
                            vertical: 16 * s,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44 * s,
                                height: 44 * s,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: state == OptionState.idle
                                      ? AppColors.tealBg
                                      : Colors.white.withValues(alpha: 0.25),
                                  border: Border.all(color: accent, width: 2),
                                ),
                                child: Center(
                                  child: Text(
                                    letter,
                                    style: TextStyle(
                                      color: accent == AppColors.cream
                                          ? Colors.white
                                          : accent,
                                      fontSize: 20 * s,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16 * s),
                              Expanded(
                                child: Text(
                                  text,
                                  style: TextStyle(
                                    color:
                                        state == OptionState.dim ||
                                            state == OptionState.idle
                                        ? AppColors.ink
                                        : Colors.white,
                                    fontSize: 22 * s,
                                    fontWeight: FontWeight.w700,
                                    height: 1.3,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12 * s),
                              trailing,
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FactPanel extends StatelessWidget {
  const _FactPanel({required this.fact});

  final String fact;

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return DashedBorder(
      radius: 20 * s,
      padding: EdgeInsets.all(20 * s),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20 * s),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.skyBlue.withValues(alpha: 0.14),
              AppColors.teal.withValues(alpha: 0.10),
            ],
          ),
        ),
        padding: EdgeInsets.all(18 * s),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46 * s,
              height: 46 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.skyBlue.withValues(alpha: 0.25),
                boxShadow: AppGlows.tealGlow(s, alpha: 0.25),
              ),
              child: Center(
                child: Text('💡', style: TextStyle(fontSize: 22 * s)),
              ),
            ),
            SizedBox(width: 14 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '¿SABÍAS QUE...?',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 14 * s,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6 * s),
                  Text(
                    fact,
                    style: TextStyle(
                      color: AppColors.bone.withValues(alpha: 0.92),
                      fontSize: 17 * s,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingTrophy extends StatefulWidget {
  const _PulsingTrophy();

  @override
  State<_PulsingTrophy> createState() => _PulsingTrophyState();
}

class _PulsingTrophyState extends State<_PulsingTrophy>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Transform.scale(scale: 1 + t * 0.04, child: child);
      },
      child: Container(
        width: 150 * s,
        height: 150 * s,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.goldLight, AppColors.goldDark],
          ),
          border: Border.all(color: AppColors.ink, width: 3 * s),
          boxShadow: AppGlows.goldGlow(s, alpha: 0.45),
        ),
        child: Center(
          child: Icon(
            Icons.emoji_events_rounded,
            size: 84 * s,
            color: AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class _ResultsView extends ConsumerWidget {
  const _ResultsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider)!;
    final score = game.score;
    final total = game.questions.length;
    final s = sc(context, 1);
    final perfect = score == total;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (perfect || score >= total - 1)
          const IgnorePointer(child: ConfettiRain()),
        Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(32 * s),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('🦕', style: TextStyle(fontSize: 44 * s)),
                SizedBox(height: 10 * s),
                const _PulsingTrophy(),
                SizedBox(height: 26 * s),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 28 * s,
                    vertical: 10 * s,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.ink, width: 2 * s),
                    boxShadow: AppGlows.card(s),
                  ),
                  child: Text(
                    '¡RONDA COMPLETADA!',
                    style: TextStyle(
                      color: AppColors.tealDark,
                      fontSize: 30 * s,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                SizedBox(height: 16 * s),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '$score',
                      style: TextStyle(
                        color: AppColors.gold,
                        fontSize: 52 * s,
                        fontWeight: FontWeight.w900,
                        shadows: [
                          Shadow(
                            color: AppColors.gold.withValues(alpha: 0.5),
                            blurRadius: 24 * s,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12 * s),
                      child: Text(
                        'de $total aciertos',
                        style: TextStyle(
                          color: AppColors.foam.withValues(alpha: 0.9),
                          fontSize: 22 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16 * s),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 680 * s),
                  child: Text(
                    _resultMessage(score, total),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.foam.withValues(alpha: 0.9),
                      fontSize: 19 * s,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 36 * s),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GlossyButton(
                      label: 'JUGAR OTRA VEZ',
                      icon: Icons.restart_alt_rounded,
                      fontSize: 18,
                      verticalPadding: 14,
                      horizontalPadding: 34,
                      onPressed: () => ref
                          .read(screenControllerProvider.notifier)
                          .openGame(),
                    ),
                    SizedBox(width: 16 * s),
                    OutlinedButton.icon(
                      onPressed: () =>
                          ref.read(screenControllerProvider.notifier).goHome(),
                      icon: Icon(Icons.home_rounded, size: 24 * s),
                      label: Text(
                        'Inicio',
                        style: TextStyle(
                          fontSize: 18 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _resultMessage(int score, int total) {
    if (score == total) {
      return '¡PERFECTO! Eres leyenda del océano Mesozoico. Los paleontólogos estudiarían tus conocimientos.';
    }
    final ratio = score / total;
    if (ratio >= 0.6) {
      return '¡Gran explorador del tiempo profundo! Los saurios marinos te saludan desde las profundidades.';
    }
    if (ratio >= 0.4) {
      return 'Buen comienzo. El mar antiguo todavía esconde secretos para ti.';
    }
    return 'Los fósiles guardan sus misterios. ¡Sumérgete de nuevo!';
  }
}
