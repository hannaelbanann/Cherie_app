import 'package:flutter/material.dart';
import '../data/app_data.dart';
import 'photo_card.dart';

class PhotoGrid extends StatelessWidget {
  final List<int> items;
  final Set<int> favorites;
  final Function(int) onFavorite;

  const PhotoGrid({
    super.key,
    required this.items,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          final photoIndex = items[index];

          return PhotoCard(
            photo: photos[photoIndex],
            isFavorite: favorites.contains(photoIndex),
            onFavorite: () => onFavorite(photoIndex),
          );
        },
        childCount: items.length,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 14,
        childAspectRatio: 0.68,
      ),
    );
  }
}
