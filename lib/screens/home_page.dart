import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../data/app_data.dart';
import '../widgets/page_header.dart';
import '../widgets/photo_grid.dart';

class HomePage extends StatelessWidget {
  final Set<int> favorites;
  final Function(int) onFavorite;
  final VoidCallback onOpenMusic;

  const HomePage({
    super.key,
    required this.favorites,
    required this.onFavorite,
    required this.onOpenMusic,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: PageHeader(
            title: 'hey,gorgeous'
                ,
            subtitle: 'Find things that feel like you.',
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: GestureDetector(
              onTap: onOpenMusic,
              child: Container(
                height: 155,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: wine,
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=900',
                    ),
                    fit: BoxFit.cover,
                    opacity: 0.25,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'THE CHÉRIE PLAYLIST',
                      style: TextStyle(
                        color: blush,
                        fontSize: 10,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A soundtrack for your mood.',
                      style: GoogleFonts.playfairDisplay(
                        color: cream,
                        fontSize: 23,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Icon(
                          Icons.play_circle_fill,
                          color: cream,
                          size: 27,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'LISTEN NOW',
                          style: TextStyle(
                            color: cream,
                            letterSpacing: 2,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 13),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your inspiration',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 22,
                    color: wine,
                  ),
                ),
                Text(
                  '${photos.length} ideas',
                  style: const TextStyle(
                    fontSize: 11,
                    color: muted,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          sliver: PhotoGrid(
            items: List.generate(photos.length, (i) => i),
            favorites: favorites,
            onFavorite: onFavorite,
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(height: 20),
        ),
      ],
    );
  }
}
