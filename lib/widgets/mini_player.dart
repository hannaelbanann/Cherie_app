import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../constants/app_colors.dart';
import '../models/song.dart';

class MiniPlayer extends StatelessWidget {
  final AudioPlayer player;
  final Song song;
  final VoidCallback onPlay;
  final VoidCallback onNext;
  final VoidCallback onOpen;

  const MiniPlayer({
    super.key,
    required this.player,
    required this.song,
    required this.onPlay,
    required this.onNext,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 5, 12, 5),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: wine,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                song.image,
                width: 39,
                height: 39,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: const TextStyle(
                      color: cream,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    song.artist,
                    style: const TextStyle(
                      color: blush,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
            StreamBuilder<PlayerState>(
              stream: player.playerStateStream,
              builder: (context, snapshot) {
                final playing = snapshot.data?.playing ?? false;

                return IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: onPlay,
                  icon: Icon(
                    playing ? Icons.pause : Icons.play_arrow,
                    color: cream,
                  ),
                );
              },
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: onNext,
              icon: const Icon(
                Icons.skip_next,
                color: cream,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
