import 'package:material_ui/material_ui.dart';
import 'package:just_audio/just_audio.dart';
import '../constants/app_colors.dart';
import '../data/app_data.dart';
import '../widgets/mini_player.dart';
import 'home_page.dart';
import 'explore_page.dart';
import 'music_page.dart';
import 'saved_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  int currentSong = 0;

  final AudioPlayer player = AudioPlayer();
  final Set<int> favorites = {};

  bool shuffle = false;

  Future<void> playSong(int index) async {
    try {
      if (currentSong == index &&
          player.processingState != ProcessingState.idle) {
        if (player.playing) {
          await player.pause();
        } else {
          await player.play();
        }
      } else {
        currentSong = index;
        if (mounted) setState(() {});
        await player.setUrl(songs[index].url);
        await player.play();
      }
    } catch (e) {
      debugPrint('Music error: $e');
    }

    if (mounted) setState(() {});
  }

  Future<void> nextSong() async {
    final next = shuffle
        ? (currentSong + 2) % songs.length
        : (currentSong + 1) % songs.length;

    await playSong(next);
  }

  Future<void> previousSong() async {
    await playSong((currentSong - 1 + songs.length) % songs.length);
  }

  void toggleFavorite(int index) {
    setState(() {
      if (!favorites.add(index)) {
        favorites.remove(index);
      }
    });
  }

  @override
  void initState() {
    super.initState();

    player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        nextSong();
      }
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        favorites: favorites,
        onFavorite: toggleFavorite,
        onOpenMusic: () => setState(() => selectedIndex = 2),
      ),
      ExplorePage(
        favorites: favorites,
        onFavorite: toggleFavorite,
      ),
      MusicPage(
        player: player,
        currentSong: currentSong,
        favorites: favorites,
        isShuffle: shuffle,
        onShuffle: () => setState(() => shuffle = !shuffle),
        onPlay: playSong,
        onNext: nextSong,
        onPrevious: previousSong,
      ),
      SavedPage(
        favorites: favorites,
        onFavorite: toggleFavorite,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: selectedIndex,
                children: pages,
              ),
            ),
            MiniPlayer(
              player: player,
              song: songs[currentSong],
              onPlay: () => playSong(currentSong),
              onNext: nextSong,
              onOpen: () => setState(() => selectedIndex = 2),
            ),
            NavigationBar(
              backgroundColor: cream,
              selectedIndex: selectedIndex,
              indicatorColor: blush,
              height: 68,
              onDestinationSelected: (index) {
                setState(() => selectedIndex = index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home, color: burgundy),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore, color: burgundy),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Icon(Icons.music_note_outlined),
                  selectedIcon: Icon(Icons.music_note, color: burgundy),
                  label: 'Music',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bookmark_border),
                  selectedIcon: Icon(Icons.bookmark, color: burgundy),
                  label: 'Saved',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
