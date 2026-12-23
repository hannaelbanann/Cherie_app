import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import '../constants/app_colors.dart';
import '../data/app_data.dart';
import '../widgets/page_header.dart';

class MusicPage extends StatelessWidget {
  final AudioPlayer player;
  final int currentSong;
  final Set<int> favorites;
  final bool isShuffle;
  final Function(int) onPlay;
  final VoidCallback onShuffle;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const MusicPage({
    super.key,
    required this.player,
    required this.currentSong,
    required this.favorites,
    required this.isShuffle,
    required this.onPlay,
    required this.onShuffle,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: PageHeader(
            title: 'The music room.',
            subtitle: 'A soundtrack for every version of you.',
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: wine,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(17),
                    child: Image.network(
                      songs[currentSong].image,
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'NOW PLAYING',
                    style: GoogleFonts.poppins(
                      color: blush,
                      fontSize: 9,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    songs[currentSong].title,
                    style: GoogleFonts.playfairDisplay(
                      color: cream,
                      fontSize: 25,
                    ),
                  ),
                  Text(
                    songs[currentSong].artist,
                    style: const TextStyle(
                      color: blush,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 15),
                  StreamBuilder<Duration>(
                    stream: player.positionStream,
                    builder: (context, snapshot) {
                      final position =
                          snapshot.data ?? Duration.zero;
                      final duration =
                          player.duration ?? Duration.zero;

                      final max = duration.inMilliseconds > 0
                          ? duration.inMilliseconds.toDouble()
                          : 1.0;

                      return Column(
                        children: [
                          Slider(
                            value: position.inMilliseconds
                                .toDouble()
                                .clamp(0.0, max),
                            max: max,
                            activeColor: blush,
                            inactiveColor: Colors.white24,
                            onChanged: duration == Duration.zero
                                ? null
                                : (value) {
                              player.seek(
                                Duration(
                                  milliseconds: value.round(),
                                ),
                              );
                            },
                          ),
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                formatDuration(position),
                                style: const TextStyle(
                                  color: blush,
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                formatDuration(duration),
                                style: const TextStyle(
                                  color: blush,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: onShuffle,
                        icon: Icon(
                          Icons.shuffle,
                          color: isShuffle ? blush : Colors.white54,
                        ),
                      ),
                      IconButton(
                        onPressed: onPrevious,
                        icon: const Icon(
                          Icons.skip_previous,
                          color: cream,
                          size: 34,
                        ),
                      ),
                      StreamBuilder<PlayerState>(
                        stream: player.playerStateStream,
                        builder: (context, snapshot) {
                          final playing =
                              snapshot.data?.playing ?? false;

                          return IconButton(
                            onPressed: () => onPlay(currentSong),
                            iconSize: 46,
                            icon: Icon(
                              playing
                                  ? Icons.pause_circle_filled
                                  : Icons.play_circle_fill,
                              color: cream,
                            ),
                          );
                        },
                      ),
                      IconButton(
                        onPressed: onNext,
                        icon: const Icon(
                          Icons.skip_next,
                          color: cream,
                          size: 34,
                        ),
                      ),
                      const Icon(
                        Icons.favorite_border,
                        color: Colors.white54,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your playlist',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 23,
                    color: wine,
                  ),
                ),
                Text(
                  '${songs.length} TRACKS',
                  style: const TextStyle(
                    color: muted,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, index) {
              final song = songs[index];
              final active = currentSong == index;

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 4,
                ),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: Image.network(
                    song.image,
                    width: 52,
                    height: 52,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  song.title,
                  style: TextStyle(
                    color: active ? burgundy : wine,
                    fontWeight:
                    active ? FontWeight.bold : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
                subtitle: Text(
                  song.artist,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 10,
                  ),
                ),
                trailing: Icon(
                  active ? Icons.equalizer : Icons.play_arrow,
                  color: burgundy,
                ),
                onTap: () => onPlay(index),
              );
            },
            childCount: songs.length,
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(height: 20),
        ),
      ],
    );
  }
}


String formatDuration(Duration duration) {
  final minutes = duration.inMinutes;
  final seconds = duration.inSeconds.remainder(60);
  return '$minutes:${seconds.toString().padLeft(2, '0')}';
}
