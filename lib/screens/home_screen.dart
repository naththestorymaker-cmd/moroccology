import 'dart:async';
import 'package:flutter/material.dart';

import 'package:morocology/screens/quick/nature_explorer_screen.dart';
import 'package:morocology/screens/quick/famous_destinations_screen.dart';
import 'package:morocology/screens/quick/famous_people_screen.dart';
import 'package:morocology/screens/quick/cultural_event_screen.dart';
import 'package:morocology/screens/quick/culinary_guide_screen.dart';
import 'package:morocology/screens/quick/travel_package_detail_screen.dart';

import '../../models/destination_model.dart';
import '../../core/widgets/destination_card.dart';
import '../../core/widgets/quick_access_item.dart';
import '../../core/widgets/discover_morocco.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final PageController _controller = PageController();
  int currentIndex = 0;
  late Timer _timer;

  /// HEADER SLIDER CONTENT
  final List<Destination> highlights = [

    Destination(
      title: "Journey Through the Sahara",
      subtitle: "Camel caravans across the golden dunes.",
      image: "assets/images/sahara_desert.jpg",
    ),

    Destination(
      title: "Colours of the Souks",
      subtitle: "Markets filled with crafts and spices.",
      image: "assets/images/souk.jpg",
    ),

    Destination(
      title: "Moroccan Architecture",
      subtitle: "Intricate doors and timeless design.",
      image: "assets/images/moroccan_door.jpg",
    ),

    Destination(
      title: "Lanterns of Marrakech",
      subtitle: "A glow of Moroccan craftsmanship.",
      image: "assets/images/lantern.jpg",
    ),
  ];

  @override
  void initState() {
    super.initState();

    /// AUTO SLIDER
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {

      if (currentIndex < highlights.length - 1) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }

      _controller.animateToPage(
        currentIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// HEADER
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [

                    Image.asset(
                      "assets/images/morocco_flag.png",
                      height: 28,
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      "Moroccology",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFB08968),
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),

              /// SECTION TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Discover Morocco",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// HEADER SLIDER
              SizedBox(
                height: 220,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: highlights.length,

                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },

                  itemBuilder: (context, index) {
                    return DestinationCard(
                      destination: highlights[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 14),

              /// SLIDER INDICATOR
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(highlights.length, (index) {

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: currentIndex == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? const Color(0xFFB08968)
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );

                }),
              ),

              const SizedBox(height: 28),

              /// QUICK ACCESS TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Quick Access",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// QUICK ACCESS GRID
              Center(
                child: SizedBox(
                  width: 340,
                  child: GridView.count(

                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    crossAxisCount: 2,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 18,

                    children: [

                      QuickAccessItem(
                        icon: Icons.location_city,
                        title: "Famous Destinations",
                        iconColor: const Color(0xFFB08968),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const FamousDestinationsScreen(),
                            ),
                          );
                        },
                      ),

                      QuickAccessItem(
                        icon: Icons.work,
                        title: "Travel Packages",
                        iconColor: Colors.brown,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const TravelPackageDetailScreen(),
                            ),
                          );
                        },
                      ),

                      QuickAccessItem(
                        icon: Icons.restaurant,
                        title: "Culinary Guide",
                        iconColor: Colors.teal,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const MoroccanCuisineScreen(),
                            ),
                          );
                        },
                      ),

                      QuickAccessItem(
                        icon: Icons.landscape,
                        title: "Nature Explorer",
                        iconColor: Colors.green,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const NatureExplorerScreen(),
                            ),
                          );
                        },
                      ),

                      QuickAccessItem(
                        icon: Icons.people,
                        title: "Famous People",
                        iconColor: Colors.orange,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const FamousPeopleScreen(),
                            ),
                          );
                        },
                      ),

                      QuickAccessItem(
                        icon: Icons.event,
                        title: "Cultural Event",
                        iconColor: Colors.amber,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const CulturalEventScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// DISCOVER MOROCCO SECTION
              const DiscoverMorocco(),

              const SizedBox(height: 45),

            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {

    _timer.cancel();
    _controller.dispose();

    super.dispose();
  }
}