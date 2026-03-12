import 'package:flutter/material.dart';
import 'package:morocology/screens/navigation/explore/ebook_flip_screen.dart';

/// IMPORT HALAMAN ARTIKEL
import 'package:morocology/screens/quick/culinary_guide_screen.dart';
import 'package:morocology/screens/quick/famous_destinations_screen.dart';
import 'package:morocology/screens/quick/famous_people_screen.dart';
import 'package:morocology/screens/quick/cultural_event_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              /// HEADER
              const Center(
                child: Text(
                  "Explore",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 24),

              /// HERO EBOOK
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EbookFlipScreen()),
                  );
                },

                child: Container(
                  height: 190,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),

                    image: const DecorationImage(
                      image: AssetImage("assets/images/morocco_matters.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),

                  child: Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),

                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.7),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),

                    child: const Align(
                      alignment: Alignment.bottomLeft,

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Morocco Matters",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "The Collaborative Travel Guide ➝",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// FEATURED ARTICLES
              const Text(
                "Featured Articles",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 14),

              /// GRID ARTICLES
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 14,
                mainAxisSpacing: 14,

                childAspectRatio: 0.60,

                children: [
                  _card(
                    context,
                    "The Blue City",
                    "Chefchaouen's Enchanting Streets",
                    "assets/images/chefchaouen.jpg",
                    const FamousDestinationsScreen(),
                  ),

                  _card(
                    context,
                    "The Sahara Desert",
                    "Golden dunes of Morocco",
                    "assets/images/sahara.jpg",
                    const FamousDestinationsScreen(),
                  ),

                  _card(
                    context,
                    "Imilchil Marriage Festival",
                    "A Unique Cultural Celebration",
                    "assets/images/imilchil.jpg",
                    const CulturalEventScreen(),
                  ),

                  _card(
                    context,
                    "Traditional Mint Tea",
                    "The Soul of Maghrebi Hospitality",
                    "assets/images/maghrebi.jpg",
                    const MoroccanCuisineScreen(),
                  ),

                  _card(
                    context,
                    "Chef Moha",
                    "Modern Moroccan Cuisine",
                    "assets/images/chef_moha.jpg",
                    const FamousPeopleScreen(),
                  ),

                  _card(
                    context,
                    "Taste of Morocco: Maakouda",
                    "Famous Moroccan Street Food",
                    "assets/images/maakouda.jpg",
                    const MoroccanCuisineScreen(),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// CARD
  Widget _card(
    BuildContext context,
    String title,
    String subtitle,
    String image,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),

              child: Image.asset(
                image,
                height: 115,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            /// TEXT AREA
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// TITLE
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    /// SUBTITLE
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),

                    const Spacer(),

                    /// BUTTON
                    const Text(
                      "Learn More →",
                      style: TextStyle(
                        color: Color(0xFF8C5E3C),
                        fontWeight: FontWeight.w600,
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
