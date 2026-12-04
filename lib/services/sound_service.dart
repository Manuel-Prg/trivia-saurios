import 'package:audioplayers/audioplayers.dart';

class SoundService {
  SoundService._();

  static final SoundService instance = SoundService._();

  AudioPlayer? _correctPlayer;
  AudioPlayer? _wrongPlayer;

  Future<void> playCorrect() {
    final player = _correctPlayer ??= AudioPlayer();
    return _restart(player, 'audios/marimba-ui-correct.mp3');
  }

  Future<void> playWrong() {
    final player = _wrongPlayer ??= AudioPlayer();
    return _restart(player, 'audios/incorrect-answer.mp3');
  }

  Future<void> _restart(AudioPlayer player, String asset) async {
    try {
      await player.stop();
      await player.play(AssetSource(asset));
    } catch (_) {
      return;
    }
  }
}
