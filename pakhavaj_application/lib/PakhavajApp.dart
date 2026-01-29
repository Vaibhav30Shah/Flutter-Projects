import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(PakhavajApp());
}

class PakhavajApp extends StatefulWidget {
  @override
  _PakhavajAppState createState() => _PakhavajAppState();
}

class _PakhavajAppState extends State<PakhavajApp> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  double _tempo = 1.0; // Default tempo (1x speed)

  // Teen Taal sequence (Modify for other taals)
  final List<String> teenTaal = [
    "dha.mp3", "dhin.mp3", "dhin.mp3", "dha.mp3",
    "dha.mp3", "dhin.mp3", "dhin.mp3", "dha.mp3",
    "na.mp3", "tin.mp3", "tin.mp3", "ta.mp3",
    "ta.mp3", "dhin.mp3", "dhin.mp3", "dha.mp3",
  ];

  void _playTaal() async {
    _isPlaying = true;
    while (_isPlaying) {
      for (String bol in teenTaal) {
        if (!_isPlaying) break; // Stop playback if user presses stop
        _player.play(AssetSource(bol)); // Play bol sound
        await Future.delayed(Duration(milliseconds: (600 / _tempo).round())); // Adjust tempo
      }
    }
  }

  void _stopTaal() {
    setState(() {
      _isPlaying = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Pakhavaj Player')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Teen Taal", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Slider(
              value: _tempo,
              min: 0.5,
              max: 2.0,
              divisions: 15,
              label: "Tempo: ${_tempo.toStringAsFixed(1)}x",
              onChanged: (value) {
                setState(() {
                  _tempo = value;
                });
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isPlaying ? null : _playTaal,
                  child: Text("Play"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _stopTaal,
                  child: Text("Stop"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
