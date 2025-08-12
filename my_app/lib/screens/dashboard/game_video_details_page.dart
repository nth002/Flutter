import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class GameVideoDetailsPage extends StatefulWidget {
  final Map<String, dynamic> videoData;
  const GameVideoDetailsPage({super.key, required this.videoData});

  @override
  State<GameVideoDetailsPage> createState() => _GameVideoDetailsPageState();
}

class _GameVideoDetailsPageState extends State<GameVideoDetailsPage> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoData['videoPath'])
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.videoData['title']),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Game Statistics Section
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem('Player', 'John Doe'),
                        _buildStatItem('Handicap', '12.4'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem('Date', '2023-06-15'),
                        _buildStatItem('Course', 'Pebble Beach'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem('Total Score', '78'),
                        _buildStatItem('Play Time', '2h 45m'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Video Player Section
            Text(
              'Game Recording',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        VideoPlayer(_controller),
                        if (!_controller.value.isInitialized)
                          const CircularProgressIndicator(),
                        if (_controller.value.isInitialized)
                          IconButton(
                            icon: Icon(
                              _isPlaying ? Icons.pause : Icons.play_arrow,
                              size: 50,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPlaying = !_isPlaying;
                                _isPlaying ? _controller.play() : _controller.pause();
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                  VideoProgressIndicator(
                    _controller,
                    allowScrubbing: true,
                    colors: const VideoProgressColors(
                      playedColor: Colors.green,
                      bufferedColor: Colors.grey,
                      backgroundColor: Colors.grey,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.replay_10),
                        onPressed: () => _controller.seekTo(
                            _controller.value.position - const Duration(seconds: 10)),
                      ),
                      IconButton(
                        icon: const Icon(Icons.forward_10),
                        onPressed: () => _controller.seekTo(
                            _controller.value.position + const Duration(seconds: 10)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Additional Game Data Section
            Text(
              'Performance Metrics',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            DataTable(
              columns: const [
                DataColumn(label: Text('Metric')),
                DataColumn(label: Text('Value')),
              ],
              rows: const [
                DataRow(cells: [
                  DataCell(Text('Driving Accuracy')),
                  DataCell(Text('72%')),
                ]),
                DataRow(cells: [
                  DataCell(Text('Greens in Regulation')),
                  DataCell(Text('65%')),
                ]),
                DataRow(cells: [
                  DataCell(Text('Putts per Round')),
                  DataCell(Text('29.3')),
                ]),
                DataRow(cells: [
                  DataCell(Text('Longest Drive')),
                  DataCell(Text('285 yds')),
                ]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}