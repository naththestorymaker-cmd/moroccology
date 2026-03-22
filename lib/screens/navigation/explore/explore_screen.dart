import 'package:flutter/material.dart';
import 'package:morocology/screens/navigation/explore/ebook_flip_screen.dart';
import 'package:morocology/core/widgets/quick_access_item.dart';
import 'package:morocology/screens/quick/culinary_guide_screen.dart';
import 'package:morocology/screens/quick/cultural_event_screen.dart';
import 'package:morocology/screens/quick/famous_destinations_screen.dart';
import 'package:morocology/screens/quick/famous_people_screen.dart';
import 'package:morocology/screens/quick/nature_explorer_screen.dart';
import 'package:morocology/screens/quick/travel_package_detail_screen.dart';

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
                          Colors.black.withOpacity(0.85),
                          Colors.black.withOpacity(0.15),
                          Colors.transparent,
                        ],
                        stops: [0.0, 0.5, 1.0],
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

              /// QUICK ACCESS TITLE
              const Text(
                "What are you looking for?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 4),
              const Text(
                "Tap a category to start exploring",
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF9E9E9E),
                ),
              ),

              const SizedBox(height: 16),

              /// QUICK ACCESS GRID
              GridView.count(
                childAspectRatio: 0.9,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,

                children: [
                  QuickAccessItem(
                    icon: Icons.location_city,
                    title: "Famous Destinations",
                    subtitle: "Cities, medinas & more",
                    iconColor: Color(0xFF1A6FB5),
                    backgroundColor: Color(0xFFD6E9F8),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FamousDestinationsScreen(),
                        ),
                      );
                    },
                  ),

                  QuickAccessItem(
                    icon: Icons.work,
                    title: "Travel Package",
                    subtitle: "Curated trips & deals",
                    iconColor: Color(0xFF1A7A5E),
                    backgroundColor: Color(0xFFD0EFE5),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TravelPackageDetailScreen(),
                        ),
                      );
                    },
                  ),

                  QuickAccessItem(
                    icon: Icons.restaurant,
                    title: "Culinary Guide",
                    subtitle: "Tagines, street food & more",
                    iconColor: Color(0xFFC0392B),
                    backgroundColor: Color(0xFFFAD7D3),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MoroccanCuisineScreen(),
                        ),
                      );
                    },
                  ),

                  QuickAccessItem(
                    icon: Icons.landscape,
                    title: "Nature Explorer",
                    subtitle: "Mountains, desert & coasts",
                    iconColor: Color(0xFFB8860B),
                    backgroundColor: Color(0xFFFDF0C0),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NatureExplorerScreen(),
                        ),
                      );
                    },
                  ),

                  QuickAccessItem(
                    icon: Icons.people,
                    title: "Inspiring Figures",
                    subtitle: "Icons from Moroccan history",
                    iconColor: Color(0xFF6A0DAD),
                    backgroundColor: Color(0xFFEAD6F5),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FamousPeopleScreen(),
                        ),
                      );
                    },
                  ),

                  QuickAccessItem(
                    icon: Icons.event,
                    title: "Cultural Event",
                    subtitle: "Festivals, music & traditions",
                    iconColor: Color(0xFFD2691E),
                    backgroundColor: Color(0xFFFDE8D0),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CulturalEventScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
