import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/photo.dart';
import '../screens/photo_details_page.dart';

class PhotoCard extends StatelessWidget {
  final Photo photo;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const PhotoCard({
    super.key,
    required this.photo,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PhotoDetailsPage(
              photo: photo,
              isFavorite: isFavorite,
              onFavorite: onFavorite,
            ),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              photo.image,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  color: blush,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: burgundy,
                      strokeWidth: 2,
                    ),
                  ),
                );
              },
              errorBuilder: (_, _, _) => Container(
                color: blush,
                child: const Icon(
                  Icons.image_not_supported_outlined,
                  color: burgundy,
                ),
              ),
            ),
            Positioned(
              top: 9,
              right: 9,
              child: GestureDetector(
                onTap: onFavorite,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: cream,
                  child: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: burgundy,
                    size: 18,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.72),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      photo.title,
                      maxLines: 2,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      photo.category.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
