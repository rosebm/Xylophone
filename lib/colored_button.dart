import 'package:flutter/cupertino.dart';
import 'package:just_audio/just_audio.dart';

class ColoredButton extends StatelessWidget {
  ColoredButton({
    required this.color,
    required this.soundNumber,
    this.text = "",
    super.key,
  });

  final Color color;
  final int soundNumber;
  final String text;

  static AudioPlayer _player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CupertinoButton.filled(
        child: Text(text),
        color: color,
        borderRadius: BorderRadius.all(Radius.circular(0.0)),
        onPressed: () async {
          _playSound(soundNumber+1);
        },
      ),
    );
  }

  void _playSound(int soundNumber) async {
    await _player.setAsset('assets/note$soundNumber.wav');
    _player.play();
  }
}
