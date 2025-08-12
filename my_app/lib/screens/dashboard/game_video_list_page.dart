import 'package:flutter/material.dart';
import 'game_video_details_page.dart';

class GameVideoListPage extends StatelessWidget {
  const GameVideoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> gameVideos = [
      {
        'title': 'Best Birdies 2023',
        'date': '2023-06-15',
        'course': 'Pebble Beach',
        'videoPath': 'assets/videos/sample.mp4'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Game Videos'),
      ),
      body: ListView.builder(
        itemCount: gameVideos.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.videocam),
            title: Text(gameVideos[index]['title']),
            subtitle: Text('${gameVideos[index]['course']} • ${gameVideos[index]['date']}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GameVideoDetailsPage(
                    videoData: gameVideos[index],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}