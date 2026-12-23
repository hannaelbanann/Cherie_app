import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../widgets/page_header.dart';
import '../widgets/photo_grid.dart';

class SavedPage extends StatelessWidget {
  final Set<int> favorites;
  final Function(int) onFavorite;

  const SavedPage({
    super.key,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final saved = favorites.toList();

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: PageHeader(
            title: 'Your collection.',
            subtitle: 'Everything you love, in one place.',
          ),
        ),
        if (saved.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.bookmark_border,
                  size: 60,
                  color: burgundy,
                ),
                const SizedBox(height: 15),
                Text(
                  'Your collection is waiting.',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 22,
                    color: wine,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Save the things that inspire you.',
                  style: TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            sliver: PhotoGrid(
              items: saved,
              favorites: favorites,
              onFavorite: onFavorite,
            ),
          ),
      ],
    );
  }
}
