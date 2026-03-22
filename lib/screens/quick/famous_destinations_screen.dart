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
        'Merzouga is a small village in southeastern Morocco, sitting at the edge of the Sahara Desert near the magnificent Erg Chebbi dunes. Rising up to 150 meters high, these golden sand dunes are among the most spectacular in all of Morocco. Visitors come here for unforgettable camel trekking at sunset, overnight stays in traditional Berber desert camps under a blanket of stars, and exhilarating 4x4 excursions across the vast desert landscape. The village itself offers a glimpse into the daily life of the Amazigh people who have called this harsh yet breathtaking environment home for centuries.',
    'image': 'assets/images/merzouga.jpg',
    'bestTime': 'Autumn — Spring',
    'category': 'village',
  },
  {
    'title': 'Marrakech',
    'description':
        'Marrakech, known as the Red City for its distinctive rose-colored walls and buildings, is one of Morocco\'s most vibrant and iconic destinations. Nestled at the foot of the Atlas Mountains, the city is a sensory feast of color, sound, and aroma — from the labyrinthine souks filled with spices, leather, and handcrafted goods, to the legendary Jemaa el-Fna square where storytellers, musicians, and street performers gather each evening. Historic landmarks such as the Koutoubia Mosque, Bahia Palace, Saadian Tombs, and the Majorelle Garden reflect centuries of dynastic rule and architectural brilliance that continue to captivate millions of visitors each year.',
    'image': 'assets/images/marrakesh.jpg',
    'bestTime': 'Winter',
    'category': 'city',
  },
  {
    'title': 'Ouarzazate',
    'description':
        'Often called the "Hollywood of Morocco", Ouarzazate is a cinematic city located at the gateway to the Sahara, where the High Atlas Mountains meet the vast desert plains. Its world-famous film studios have served as the backdrop for blockbuster productions including Gladiator, The Mummy, Kingdom of Heaven, and Game of Thrones, drawing filmmakers and tourists alike. Beyond its silver screen fame, Ouarzazate is home to the stunning Taourirt Kasbah and serves as the perfect launching point for exploring the nearby UNESCO World Heritage site of Aït Ben Haddou, a breathtaking ancient ksar that has stood for over a thousand years.',
    'image': 'assets/images/ouarzazate.jpg',
    'bestTime': 'Spring — Autumn',
    'category': 'city',
  },
  {
    'title': 'Chefchaouen',
    'description':
        'Chefchaouen, affectionately known as the Blue Pearl of Morocco, is one of the most visually striking towns in the world, nestled high in the Rif Mountains of northern Morocco. Its winding medina streets, staircases, and building facades are painted in an enchanting palette of blue and white, creating an atmosphere that feels both dreamlike and deeply historic. Founded in 1471 as a small fortress, the town has grown into a beloved destination for travelers seeking tranquility, authentic Moroccan culture, and stunning mountain scenery. The surrounding Rif Mountains also offer excellent hiking trails, waterfalls, and cedar forests teeming with Barbary macaques.',
    'image': 'assets/images/chefchaouen.jpg',
    'bestTime': 'Spring — Autumn',
    'category': 'city',
  },

  // ===== RELIGIOUS =====
  {
    'title': 'Hassan II Mosque',
    'description':
        'The Hassan II Mosque in Casablanca is one of the largest and most awe-inspiring mosques in the world, standing as a monumental testament to Moroccan craftsmanship and Islamic architecture. Built on a promontory overlooking the Atlantic Ocean, the mosque can accommodate over 100,000 worshippers in its prayer hall and surrounding esplanade. Its minaret soars 210 meters into the sky, making it the tallest religious structure in the world, and is crowned with a laser beam that points toward Mecca each night. The interior is an extraordinary showcase of Moroccan artisanal skill, featuring hand-carved cedarwood ceilings, intricate zellige tilework, and ornate marble floors crafted by over 10,000 artisans.',
    'image': 'assets/images/hassan2.jpg',
    'bestTime': 'All Year',
    'category': 'religious',
  },
  {
    'title': 'St. Peter\'s Cathedral',
    'description':
        'St. Peter\'s Cathedral in Rabat is a remarkable symbol of Morocco\'s rich religious diversity and its history of coexistence between different faiths and cultures. Built during the French Protectorate era in the early 20th century, this Roman Catholic cathedral stands in the heart of the capital city, not far from the Royal Palace. Its elegant Gothic-inspired architecture, featuring pointed arches, stained glass windows, and a distinctive stone facade, offers a striking contrast to the surrounding Islamic architecture of the medina. Today the building serves as a cultural center and continues to hold religious services, welcoming visitors of all backgrounds to appreciate its historical and architectural significance.',
    'image': 'assets/images/st_peter.jpg',
    'bestTime': 'All Year',
    'category': 'religious',
  },

  // ===== HISTORICAL =====
  {
    'title': 'Ait Ben Haddou',
    'description':
        'Aït Ben Haddou is a breathtaking ancient ksar — a fortified village — located along the former caravan route between the Sahara and Marrakech in southern Morocco. Designated a UNESCO World Heritage Site in 1987, this remarkably preserved earthen clay architecture dates back to at least the 11th century and stands as one of the finest examples of southern Moroccan style pisé construction. The ksar is composed of six family groupings or ksour, rising dramatically from the valley floor with towers, high walls, and ornate decorative details. Its timeless beauty has made it one of the most filmed locations in the world, appearing in productions such as Gladiator, The Mummy, and Game of Thrones.',
    'image': 'assets/images/ait_ben_haddou.jpg',
    'bestTime': 'Spring',
    'category': 'historical',
  },
  {
    'title': 'Volubilis',
    'description':
        'Volubilis is Morocco\'s most impressive and best-preserved ancient Roman archaeological site, located near the imperial city of Meknes in the fertile Khaled plain. Founded as early as the 3rd century BC as a Berber settlement, it later became one of the most remote outposts of the Roman Empire and served as the capital of the Roman province of Mauretania Tingitana. At its peak, Volubilis was home to over 20,000 inhabitants and featured grand public buildings including a basilica, capitol, triumphal arch, and dozens of wealthy townhouses adorned with remarkably well-preserved mosaic floors depicting mythological scenes. Designated a UNESCO World Heritage Site in 1997, the ruins offer a profound window into the classical heritage and multicultural history of ancient Morocco.',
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

  void _showDestinationDetail(
    BuildContext context,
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

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (context, setModalState) {
          final isSaved = savedProvider.isSaved(item.id);

          return Container(
            height: MediaQuery.of(context).size.height * 0.85,
            decoration: const BoxDecoration(
              color: Color(0xFFF8F5F2),
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: Column(
              children: [
                /// DRAG HANDLE
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// HERO IMAGE
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(28),
                              ),
                              child: Image.asset(
                                dest['image']!,
                                height: 280,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            /// GRADIENT OVERLAY
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(28),
                                  ),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.6),
                                    ],
                                    stops: const [0.5, 1.0],
                                  ),
                                ),
                              ),
                            ),

                            /// CATEGORY BADGE
                            Positioned(
                              top: 16,
                              left: 16,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB08968),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  dest['category']!.toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ),

                            /// CLOSE BUTTON
                            Positioned(
                              top: 16,
                              right: 16,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),

                            /// TITLE OVERLAY
                            Positioned(
                              bottom: 16,
                              left: 16,
                              right: 16,
                              child: Text(
                                dest['title']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        /// CONTENT AREA
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// BEST TIME + BOOKMARK ROW
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_month,
                                    size: 16,
                                    color: Color(0xFFB08968),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Best time: ${dest['bestTime']}',
                                    style: const TextStyle(
                                      color: Color(0xFFB08968),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const Spacer(),

                                  /// BOOKMARK BUTTON
                                  GestureDetector(
                                    onTap: () {
                                      savedProvider.toggleSaved(item);
                                      setModalState(() {});
                                      setState(() {});
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: isSaved
                                            ? const Color(0xFFB08968)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.08),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        isSaved
                                            ? Icons.bookmark
                                            : Icons.bookmark_border,
                                        color: isSaved
                                            ? Colors.white
                                            : const Color(0xFFB08968),
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              Divider(color: Colors.grey.shade200),

                              const SizedBox(height: 16),

                              /// ABOUT
                              const Text(
                                "About",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(
                                dest['description']!,
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.7,
                                  color: Colors.grey.shade700,
                                ),
                              ),

                              const SizedBox(height: 24),

                              /// INFO CHIPS
                              Row(
                                children: [
                                  _infoChip(
                                    Icons.location_on,
                                    dest['category']!,
                                  ),
                                  const SizedBox(width: 10),
                                  _infoChip(
                                    Icons.wb_sunny_outlined,
                                    dest['bestTime']!,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFB08968).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFB08968).withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFFB08968)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFFB08968),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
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
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark, color: Colors.black87),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SavedScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          /// SEARCH BAR
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: "Search destinations...",
                prefixIcon: const Icon(Icons.search, color: Color(0xFFB08968)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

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
          setState(() => selectedCategory = value);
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

    return GestureDetector(
      onTap: () => _showDestinationDetail(context, dest, savedProvider),
      child: Container(
        height: 240,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(dest['image']!, fit: BoxFit.cover),

              Container(decoration: const BoxDecoration(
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
                    setState(() {});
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
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          size: 12,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Best: ${dest['bestTime']}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}