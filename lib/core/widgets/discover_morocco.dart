import 'package:flutter/material.dart';
import 'package:morocology/screens/article_detail.dart';

class DiscoverMorocco extends StatelessWidget {
  const DiscoverMorocco({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Discover Morocco",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 16),

        _buildCard(
          context,
          "assets/images/morocco_matters.jpg",
          "Insight",
          "Why Morocco Matters",
          "A Crossroads of Continents & Cultures",
          ArticleType.whyMorocco,
        ),

        _buildCard(
          context,
          "assets/images/nature_civil.jpg",
          "Geography",
          "Nature & Civilization",
          "Where Geography Shapes History",
          ArticleType.natureCivilization,
        ),

        _buildCard(
          context,
          "assets/images/tourism.jpg",
          "Sustainability",
          "Sustainable Tourism",
          "Preserving Heritage for the Future",
          ArticleType.sustainability,
        ),

        _buildCard(
          context,
          "assets/images/culture.jpg",
          "Culture",
          "Culture, Religion & People",
          "Understanding Morocco's identity",
          ArticleType.cultureReligion,
        ),

        const SizedBox(height: 12), // spacing kecil sebelum bottom nav
      ],
    );
  }

  Widget _buildCard(
    BuildContext context,
    String image,
    String tag,
    String title,
    String subtitle,
    ArticleType type,
  ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF4EFEA),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4)
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ArticleDetailScreen(
                image: image,
                tag: tag,
                title: title,
                subtitle: subtitle,
                type: type,
              ),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF4EFEA),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  image,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF9E9E9E),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Learn More →",
                      style: TextStyle(
                        color: Color(0xFFB08968),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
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