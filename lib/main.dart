import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:xylophone/Note.dart';

import 'colored_button.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(XylophoneApp());
}

class XylophoneApp extends StatelessWidget {

  final _notes = [
    Note(chakra: 'Root Chakra (Muladhara)', color: CupertinoColors.systemRed),
    Note(chakra: 'Sacral Chakra (Svadhisthana)', color: CupertinoColors.activeOrange),
    Note(chakra: 'Solar Plexus Chakra (Manipura)', color: CupertinoColors.systemYellow),
    Note(chakra: 'Heart Chakra (Anahata)', color: CupertinoColors.systemGreen),
    Note(chakra: 'Throat Chakra (Vishuddha)', color: CupertinoColors.systemBlue),
    Note(chakra: 'Third Eye Chakra (Ajna)', color: CupertinoColors.systemIndigo),
    Note(chakra: 'Crown Chakra (Sahasrara)', color: CupertinoColors.systemPurple),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Column(
            //so it takes the whole width
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ColoredButton(color: _notes[0].color, soundNumber: 0),
              ColoredButton(color: _notes[1].color, soundNumber: 1),
              ColoredButton(color: _notes[2].color, soundNumber: 2),
              ColoredButton(color: _notes[3].color, soundNumber: 3),
              ColoredButton(color: _notes[4].color, soundNumber: 4),
              ColoredButton(color: _notes[5].color, soundNumber: 5),
              ColoredButton(color: _notes[6].color, soundNumber: 6),
            ],
          ),
        ),
      ),
    );
  }

}
