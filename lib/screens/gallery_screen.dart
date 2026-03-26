import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:video_player/video_player.dart';
import 'package:geolocator/geolocator.dart';
import '../database/db_helper.dart';
import '../models/media_item.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  _GalleryScreenState createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  // Демо-данные (можно заменить на загрузку из БД)
  final List<Map<String, String>> rawData = [
    {'url': 'https://picsum.photos/800/800', 'type': 'image'},
    {'url': 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4', 'type': 'video'},
  ];

  Future<void> _saveMedia(String url, String type) async {
    Position position = await Geolocator.getCurrentPosition();
    await DBHelper.insertMedia(MediaItem(
      url: url,
      type: type,
      lat: position.latitude,
      lng: position.longitude,
    ));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Сохранено с координатами: ${position.latitude}")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Лентаaaa")),
      body: ListView.builder(
        itemCount: rawData.length,
        itemBuilder: (context, index) {
          final item = rawData[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                item['type'] == 'image'
                    ? SizedBox(
                        height: 400,
                        child: PhotoView(imageProvider: NetworkImage(item['url']!)),
                      )
                    : VideoPost(url: item['url']!),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
                    IconButton(
                      icon: Icon(Icons.save),
                      onPressed: () => _saveMedia(item['url']!, item['type']!),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class VideoPost extends StatefulWidget {
  final String url;
  const VideoPost({super.key, required this.url});
  @override
  _VideoPostState createState() => _VideoPostState();
}

class _VideoPostState extends State<VideoPost> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.url)
      ..initialize().then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_controller.value.isInitialized)
          AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)),
        VideoProgressIndicator(_controller, allowScrubbing: true), // Перемотка
        IconButton(
          icon: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
          onPressed: () => setState(() => _controller.value.isPlaying ? _controller.pause() : _controller.play()),
        ),
      ],
    );
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }
}