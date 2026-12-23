import 'package:material_ui/material_ui.dart';
import '../constants/app_colors.dart';
import '../data/app_data.dart';
import '../widgets/page_header.dart';
import '../widgets/photo_grid.dart';

class ExplorePage extends StatefulWidget {
  final Set<int> favorites;
  final Function(int) onFavorite;

  const ExplorePage({
    super.key,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController searchController = TextEditingController();

  String query = '';
  String selectedCategory = 'All';

  final categories = [
    'All',
    'Fashion',
    'Beauty',
    'Lifestyle',
    'Christmas',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = List.generate(photos.length, (i) => i).where((i) {
      final photo = photos[i];

      final matchesSearch =
          photo.title.toLowerCase().contains(query.toLowerCase()) ||
              photo.category.toLowerCase().contains(query.toLowerCase());

      final matchesCategory =
          selectedCategory == 'All' ||
              photo.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Column(
      children: [
        const PageHeader(
          title: 'Explore.',
          subtitle: 'A world of beautiful inspiration.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: TextField(
            controller: searchController,
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              hintText: 'Search your aesthetic...',
              hintStyle: const TextStyle(color: muted, fontSize: 13),
              prefixIcon: const Icon(Icons.search, color: burgundy),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 42,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = categories[index];
              final active = selectedCategory == category;

              return ChoiceChip(
                label: Text(category),
                selected: active,
                onSelected: (_) {
                  setState(() => selectedCategory = category);
                },
                selectedColor: burgundy,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: active ? Colors.white : burgundy,
                  fontSize: 11,
                ),
                side: BorderSide.none,
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: results.isEmpty
              ? const Center(
            child: Text(
              'No inspiration found ♡',
              style: TextStyle(color: muted),
            ),
          )
              : CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                sliver: PhotoGrid(
                  items: results,
                  favorites: widget.favorites,
                  onFavorite: widget.onFavorite,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
