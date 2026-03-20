import 'package:flutter/material.dart';
import 'package:morocology/screens/navigation/saved_screen.dart';
import 'package:provider/provider.dart';
import 'package:morocology/providers/saved_provider.dart';
import 'package:morocology/models/saved_item.dart';

class FamousDestinationsScreen extends StatefulWidget {
  const FamousDestinationsScreen({super.key});

  @override
  State<FamousDestinationsScreen> createState() =>
      _FamousDestinationsScreenState();
}

class _FamousDestinationsScreenState extends State<FamousDestinationsScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String selectedCategory = 'all';

  final List<Map<String, String>> destinations = [
    // ===== CITIES =====
    {
      'title': 'Merzouga',
      'description':
          'Gateway to the Sahara Desert, famous for the golden dunes of Erg Chebbi and unforgettable camel trekking experiences',
      'image': 'assets/images/merzouga.jpg',
      'bestTime': 'Autumn — Spring',
      'category': 'village',
    },
    {
      'title': 'Marrakech',
      'description':
          'The Red City blending ancient souks with modern luxury and vibrant culture',
      'image': 'assets/images/marrakesh.jpg',
      'bestTime': 'Winter',
      'category': 'city',
    },
    {
      'title': 'Ouarzazate',
      'description':
          'Known as the "Hollywood of Morocco", home to famous film studios and gateway to the Sahara and Ait Ben Haddou',
      'image': 'assets/images/ouarzazate.jpg',
      'bestTime': 'Spring — Autumn',
      'category': 'city',
    },
    {
      'title': 'Chefchaouen',
      'description': 
          'The "Blue Pearl" of Morocco, is a stunning, relaxed town nestled in the Rif Mountains.',
          'image': 'assets/images/chefchaouen.jpg',
          'bestTime': 'Spring — Autumn',
          'category': 'city',
    },
    
    // ===== RELIGIOUS =====
    {
      'title': 'Hassan II Mosque',
      'description':
          'One of the largest mosques in the world overlooking the Atlantic Ocean',
      'image': 'assets/images/hassan2.jpg',
      'bestTime': 'All Year',
      'category': 'religious',
    },
    {
      'title': 'St. Peter\'s Cathedral',
      'description':
          'Historic Roman Catholic cathedral in Rabat symbolizing religious diversity',
      'image': 'assets/images/st_peter.jpg',
      'bestTime': 'All Year',
      'category': 'religious',
    },

    // ===== HISTORICAL =====
    {
      'title': 'Ait Ben Haddou',
      'description': 'UNESCO World Heritage ksar and famous filming location',
      'image': 'assets/images/ait_ben_haddou.jpg',
      'bestTime': 'Spring',
      'category': 'historical',
    },
    {
      'title': 'Volubilis',
      'description':
          'Ancient Roman ruins showcasing Morocco\'s classical heritage',
      'image': 'assets/images/volubilis.jpg',
      'bestTime': 'Spring',
      'category': 'historical',
    },
  ];

  List<Map<String, String>> get filteredDestinations {
    return destinations.where((d) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          d['title']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          d['description']!.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesCategory =
          selectedCategory == 'all' || d['category'] == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final savedProvider = context.watch<SavedProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F2),
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),

        title: const Text(
          'Famous Destinations',
          style: TextStyle(
            color: Color(0xFFB08968),
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark, color: Colors.black87),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SavedScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          /// CATEGORY FILTER
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCategoryChip("All", "all"),
                _buildCategoryChip("Cities", "city"),
                _buildCategoryChip("Religious", "religious"),
                _buildCategoryChip("Historical", "historical"),
                _buildCategoryChip("Village", "village"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredDestinations.length,
              itemBuilder: (context, index) {
                final dest = filteredDestinations[index];
                return _buildDestinationCard(dest, savedProvider);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, String value) {
    final isSelected = selectedCategory == value;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        showCheckmark: false,
        selectedColor: const Color(0xFFB08968),
        backgroundColor: Colors.white,
        onSelected: (_) {
          setState(() {
            selectedCategory = value;
          });
        },
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildDestinationCard(
    Map<String, String> dest,
    SavedProvider savedProvider,
  ) {
    final item = SavedItem(
      id: dest['title']!,
      title: dest['title']!,
      description: dest['description']!,
      image: dest['image']!,
      type: SavedType.destination,
    );

    final isSaved = savedProvider.isSaved(item.id);

    return Container(
      height: 240,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 12,
            offset: Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(dest['image']!, fit: BoxFit.cover),

            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                  stops: [0.3, 1.0],
                ),
              ),
            ),

            /// CATEGORY BADGE
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFB08968),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  dest['category']!.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            /// BOOKMARK
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: () {
                  savedProvider.toggleSaved(item);
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),

            /// CONTENT
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dest['title']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dest['description']!,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Best: ${dest['bestTime']}',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
