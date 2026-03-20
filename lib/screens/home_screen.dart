import 'dart:async';
import 'package:flutter/material.dart';
import 'package:morocology/models/destination_model.dart';
import 'package:morocology/core/widgets/destination_card.dart';
import 'package:morocology/core/widgets/discover_morocco.dart';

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
                    Image.asset("assets/images/morocco_flag.png", height: 28),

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
                    Icon(
                      Icons.search,
                      color: Color(0xFFB09868),
                      size: 26,
                    ),
                  ],
                ),
              ),

              /// SECTION TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "The Soul of Morocco",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.5),
                ),
              ),

              const SizedBox(height: 16),

              /// HEADER SLIDER
              SizedBox(
                height: 245,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: highlights.length,

                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },

                  itemBuilder: (context, index) {
                    return DestinationCard(destination: highlights[index]);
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

              /// ================================
              ///  NEW QUOTE SECTION
              /// ================================
              const SizedBox(height: 28),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF6E7D8), Color(0XFFEAD8C0)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// GOLD ACCENT LINE
                      Container(
                        width: 4,
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFFB08968),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      const SizedBox(width: 14),

                      /// TEXT AREA
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.format_quote,
                              color: Color(0xFFB08968),
                              size: 20,
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Morocco has always been a land of coexistence and dialogue, where cultures meet and civilizations flourish.",
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                fontStyle: FontStyle.italic,
                              ),
                            ),

                            const SizedBox(height: 20),

                            const Text(
                              "— King Mohammed VI",
                              style: TextStyle(
                                color: Color(0xFFB08968),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              const DiscoverMorocco(),
            ],
          ),
          ),
      ),
          );
  }
  }