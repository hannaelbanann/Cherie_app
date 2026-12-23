import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../models/photo.dart';

class PhotoDetailsPage extends StatefulWidget {
  final Photo photo;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const PhotoDetailsPage({
    super.key,
    required this.photo,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  State<PhotoDetailsPage> createState() => _PhotoDetailsPageState();
}

class _PhotoDetailsPageState extends State<PhotoDetailsPage> {
  late bool saved;

  @override
  void initState() {
    super.initState();
    saved = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: Text(
          'CHÉRIE',
          style: GoogleFonts.playfairDisplay(
            letterSpacing: 3,
            color: burgundy,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              widget.onFavorite();
              setState(() => saved = !saved);
            },
            icon: Icon(
              saved ? Icons.favorite : Icons.favorite_border,
              color: burgundy,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.network(
              widget.photo.image,
              height: MediaQuery.of(context).size.height * 0.55,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 300,
                color: blush,
                child: const Icon(Icons.image_not_supported),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            widget.photo.category.toUpperCase(),
            style: const TextStyle(
              color: burgundy,
              letterSpacing: 3,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.photo.title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 30,
              color: wine,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.photo.description,
            style: const TextStyle(
              color: muted,
              height: 1.7,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              widget.onFavorite();
              setState(() => saved = !saved);
            },
            style: FilledButton.styleFrom(
              backgroundColor: burgundy,
              padding: const EdgeInsets.all(15),
            ),
            icon: Icon(
              saved ? Icons.favorite : Icons.favorite_border,
            ),
            label: Text(saved ? 'Saved to collection' : 'Save inspiration'),
          ),
        ],
      ),
    );
  }
}
