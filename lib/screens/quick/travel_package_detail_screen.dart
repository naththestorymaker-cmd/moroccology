import 'package:flutter/material.dart';

class TravelPackageDetailScreen extends StatefulWidget {
  const TravelPackageDetailScreen({super.key});

  @override
  State<TravelPackageDetailScreen> createState() =>
      _TravelPackageDetailScreenState();
}

class _TravelPackageDetailScreenState
    extends State<TravelPackageDetailScreen> {

  int expandedDay = -1;

  final Color primaryColor = const Color(0xFFB08968);
  final Color backgroundColor = const Color(0xFFF8F5F2);

  final List<Map<String, dynamic>> itinerary = [
    {
      "day": 1,
      "title": "Arrival to Marrakech",
      "description":
          "Our 7-day tour from Marrakech begins at the Marrakech airport, where our team will warmly welcome you. Meeting with the driver, then transfer to your hotel/Riad to relax before we take a short sightseeing tour of Marrakesh to get to know the city.\n\nOvernight in a Riad in Marrakech.",
    },
    {
      "day": 2,
      "title": "Guided Tour of Marrakech",
      "description":
          "After breakfast at the hotel, the whole day will be devoted to visiting the historical city of Marrakesh, the'Pearl of the South.' Since the city was one of the capitals of the Kingdom during the reign of the three dynasties of the Moroccan sultans, It got a large number of museums and architectural monuments. Each Monument in the city is a piece of art. The whole morning will be devoted to getting to know them (the Koutoubia Mosque, the Manara Pavilion surrounded by olive plantations, the tombs of the Saadian sultans, a fine example of palace architecture the Bahia Palace, El Badii palace, and the Majorelle Gardens. After lunch, you will visit the most colorful market in Morocco and the famous Jemaa El Fna square. This is a real theater in the open air where you will see snake charmers, healers, sorcerers, merchants of fruits, and exotic spices.\n\nOvernight in Marrakech."
    },
    {
      "day": 3,
      "title": "Marrakech - Atlas Mountains - Ouarzazate - Dades",
      "description":
          "In the 3rd day of our 7-day tour from Marrakech, we will take you through Atlas Mountain ‘TIZI-N-TICHKA’ in order to get to Kasbah AIT BEN HADDOU, one of the most beautiful villages in Morocco and nominated a UNESCO world heritage. Afterward, the trip will continue towards the large African filming studio in “Ouarzazate“where some famous movies have been filmed The Mummy, Gladiator, and Kingdom of heaven, and others. Lunch will be taken in Ouarzazate and then continue the road to DADES Gorges where you will spend the night in a hotel with an included dinner and breakfast. Between Ouarzazate and DADES, we will pass by the Valley of roses in KELAAT M’GOUNA, a famous place for an annual roses festival.\n\nOvernight in Dades Valley."
    },
    {
      "day": 4,
      "title": "Dades Valley to Erg Chebbi dunes",
      "description":
          "We will head toward Merzouga. On the way, we will stop for a panoramic photo near the picturesque town of Tinghir in the middle of a large palm oasis. Next, visit to the famous Todra Gorge, and walk along the gorge and the river. Later, drive to Rissani which has 'The fossil factory', where you can see the many fossils that this region is rich in.\n\nArrival in the small village of Merzouga at the foot of the golden sand dunes, we will have camel rides to the camp in the desert, the camp - accommodation has comfortable beds, individual showers, and toilets. At night, we will have a Moroccan dinner, enjoy playing drums around the fire, and listen to songs by Berbers in the desert. In addition, enjoy the stars in the clear sky.\n\nOvernight in a Luxury Desert Camp in Sahara."
    },
    {
      "day": 5,
      "title": "4x4 Excursion in Moroccan Sahara",
      "description":
          "In the morning, after breakfast at the camp, we'll meet our 4x4 driver for an excursion through the Moroccan Sahara Desert. We’ll visit local Berber nomads to experience their unique way of life and how they adapt to the harsh desert conditions. Next, we’ll explore the old M’fis mines, dating back to the French colonial period, and enjoy a panoramic view of the dunes from a nearby hill. Afterward, we’ll head to Khamlia to enjoy a traditional Gnaoua performance and a local meal for lunch. In the afternoon, you’ll check into your hotel for relaxation, with optional activities like sandboarding, quad biking, or buggy riding.\n\nOvernight in a hotel Merzouga."
    },
    {
      "day": 6,
      "title": "Merzouga Desert to Marrakech",
      "description":
          "Today, we have the longest journey of our Sahara 7-day tour from Marrakech. We will leave early from Merzouga and head back to Marrakech, with stops for coffee and lunch along the way. The drive will take approximately 8 to 9 hours.\n\nOvernight in Marrakech."
    },
    {
      "day": 7,
      "title": "Departure",
      "description":
          "In the last day of your Morocco private trip of 7-day tour from Marrakech, you will have time on your own before the transfer to the Airport for your flight back to your country."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [

          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHero(),
                _buildContent(),
              ],
            ),
          ),

          /// BACK BUTTON FIX
          Positioned(
            top: 30,
            left: 16,
            child: SafeArea(
              child: _circleIcon(
                Icons.arrow_back,
                () => Navigator.pop(context),
                ),
                ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  // ================= HERO =================

  Widget _buildHero() {
    return Stack(
      children: [
        Image.asset(
          "assets/images/riad_medina_art.jpg",
          height: 320,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Container(
          height: 320,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.5),
                Colors.transparent,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }

  // ================= CONTENT =================

  Widget _buildContent() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Riad Des Arts",
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Row(
            children: [
              Icon(Icons.location_on,
                  size: 16, color: Colors.grey),
              SizedBox(width: 6),
              Text("Medina, Marrakech",
                  style:
                      TextStyle(color: Colors.grey)),
            ],
          ),

          const SizedBox(height: 24),

          const Text("Overview",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),

          const Text(
            "In Marrakech 2 days walking tour exploring half of Marrakech iconic destination. until we head to Dades valley - Todgha Gorges – Merzouga for 3 days, the 5th day, The 6th day back to Marrakech, experiencing hot ballon air ride on top of Marrakech city, then making one of the top list to do in Marrakech, making your own babouch as a souvenir you made. Overnight in Riad for the last time. Finally, departure to your own Country.",
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          const Text("Day-by-Day Itinerary",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600)),

          const SizedBox(height: 16),

          ...itinerary
              .asMap()
              .entries
              .map((entry) =>
                  _buildItineraryItem(entry.key, entry.value))
              .toList(),

          const SizedBox(height: 30),

          _buildPricingSection(),

          const SizedBox(height: 30),

          _buildReviewsSection(),
        ],
      ),
    );
  }

  // ================= ITINERARY =================

  Widget _buildItineraryItem(
      int index, Map<String, dynamic> item) {

    final isExpanded = expandedDay == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3EE),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          GestureDetector(
            onTap: () {
              setState(() {
                expandedDay =
                    isExpanded ? -1 : index;
              });
            },
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: primaryColor,
                  child: Text("${item["day"]}",
                      style: const TextStyle(
                          color: Colors.white)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(item["title"],
                      style: const TextStyle(
                          fontWeight:
                              FontWeight.w600)),
                ),
                Icon(isExpanded
                    ? Icons.expand_less
                    : Icons.expand_more)
              ],
            ),
          ),

          if (isExpanded)
            Padding(
              padding:
                  const EdgeInsets.only(top: 12),
              child: Text(
                item["description"],
                textAlign: TextAlign.justify,
                style: const TextStyle(
                    height: 1.6),
              ),
            ),
        ],
      ),
    );
  }

  // ================= PRICING =================

  Widget _buildPricingSection() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const Text("Pricing Breakdown",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 14),

        _priceRow("Accommodation", "IDR 6,400,000"),
        _priceRow("Transport", "IDR 2,000,000"),
        _priceRow("Round Trip Ticket", "IDR 16,000,000"),
        const Divider(height: 30),
        _priceRow("Subtotal", "IDR 24,400,000"),
        _priceRow("Service (20%)", "IDR 4,880,000"),
        const Divider(height: 30),
        _priceRow("Final Total", "IDR 29,280,000",
            isTotal: true),
      ],
    );
  }

  Widget _priceRow(String title, String price,
      {bool isTotal = false}) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontWeight: isTotal
                      ? FontWeight.bold
                      : FontWeight.normal)),
          Text(price,
              style: TextStyle(
                  fontWeight: isTotal
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: isTotal
                      ? primaryColor
                      : Colors.black)),
        ],
      ),
    );
  }

  // ================= REVIEWS =================

  Widget _buildReviewsSection() {
    return const Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text("Guest Reviews",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600)),
        SizedBox(height: 14),
        _ReviewCard(
            name: "Frederik",
            review:
                "Lovely staff, good location."),
        _ReviewCard(
            name: "Akua",
            review:
                "I had a pleasant experience."),
      ],
    );
  }

  // ================= BOTTOM BAR =================

  Widget _buildBottomBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            const Text("IDR 29,280,000",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: primaryColor,
                side: const BorderSide(
                    color: Color(0xFFB08968)),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(22),
                ),
              ),
              onPressed: () {},
              child: const Text(
                "Book Now",
                style: TextStyle(
                    fontWeight: FontWeight.w600),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(
      IconData icon,
      VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:
              Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String review;

  const _ReviewCard(
      {required this.name,
      required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 14),
      padding:
          const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3EE),
        borderRadius:
            BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(name,
              style: const TextStyle(
                  fontWeight:
                      FontWeight.w600)),
          const SizedBox(height: 6),
          Text(review),
        ],
      ),
    );
  }
}