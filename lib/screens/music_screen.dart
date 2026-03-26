import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class MusicScreen extends StatefulWidget {
  @override
  _MusicScreenState createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  final AudioPlayer _player = AudioPlayer();
  final TextEditingController _urlController = TextEditingController(
    text: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"
  );

  void _loadAndPlay() async {
    try {
      await _player.setUrl(_urlController.text);
      _player.play();
    } catch (e) {
      print("Ошибка загрузки: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Музыкальный плеер")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _urlController, decoration: InputDecoration(labelText: "URL аудио")),
            SizedBox(height: 10),
            ElevatedButton(onPressed: _loadAndPlay, child: Text("Загрузить и играть")),
            StreamBuilder<Duration?>(
              stream: _player.positionStream,
              builder: (context, snapshot) {
                final position = snapshot.data ?? Duration.zero;
                final duration = _player.duration ?? Duration.zero;
                return Column(
                  children: [
                    Slider(
                      value: position.inSeconds.toDouble(),
                      max: duration.inSeconds.toDouble() > 0 ? duration.inSeconds.toDouble() : 1.0,
                      onChanged: (value) => _player.seek(Duration(seconds: value.toInt())),
                    ),
                    Text("${position.toString().split('.').first} / ${duration.toString().split('.').first}"),
                  ],
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: Icon(Icons.pause), onPressed: () => _player.pause()),
                IconButton(icon: Icon(Icons.play_arrow), onPressed: () => _player.play()),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() { _player.dispose(); super.dispose(); }
}