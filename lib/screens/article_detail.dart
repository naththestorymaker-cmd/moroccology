import 'package:flutter/material.dart';

enum ArticleType {
  whyMorocco,
  natureCivilization,
  sustainability,
  cultureReligion,
}

class ArticleDetailScreen extends StatelessWidget {
  final String image;
  final String tag;
  final String title;
  final String subtitle;
  final ArticleType type;

  const ArticleDetailScreen({
    super.key,
    required this.image,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.type,
  });

  List<Map<String, String>> _getSections() {
    switch (type) {

      case ArticleType.whyMorocco:
        return [
          {
            "heading": "Introduction",
            "content":
                "Morocco is more than a travel destination. Located at the crossroads of Africa and Europe, it has served for centuries as a bridge between civilizations. Its strategic position along the Atlantic Ocean and the Mediterranean Sea shaped trade, cultural exchange, and political influence across regions.\n\nWith a land area of 710,850 km², Morocco contains remarkable geographic diversity — from snow-capped mountains to vast deserts and fertile coastal plains.",
          },
          {
            "heading": "Geography as Identity",
            "content":
                "Morocco’s identity is deeply connected to its geography. The Atlas Mountains shaped settlement patterns and agriculture. The Sahara Desert influenced trade routes across West Africa. The Atlantic and Mediterranean coasts enabled maritime commerce and cultural exchange.\n\nNature did not just surround Moroccan civilization — it defined it.",
          },
          {
            "heading": "Cultural Significance",
            "content":
                "Morocco blends Arab, Amazigh (Berber), African, and European influences. Cities like Fes and Marrakech became centers of learning, architecture, and spirituality. This cultural diversity makes Morocco an example of how geography can nurture pluralism and resilience.",
          },
          {
            "heading": "Why It Matters Today",
            "content":
                "Understanding Morocco helps us understand how environment, culture, and history interact. Civilizations grow not in isolation, but through exchange and adaptation.",
          },
        ];

      case ArticleType.natureCivilization:
        return [
          {
            "heading": "The Sahara: Trade and Survival",
            "content":
                "The Sahara Desert was not a barrier — it was a bridge. Caravan routes transported gold, salt, and knowledge between sub-Saharan Africa and the Mediterranean world. These routes helped establish economic networks that shaped political power.",
          },
          {
            "heading": "The Atlas Mountains: Protection and Isolation",
            "content":
                "The Atlas Mountains provided natural protection and influenced settlement patterns. Communities developed unique traditions in these highlands. The mountains also affect climate, separating coastal Mediterranean zones from arid interior regions.",
          },
          {
            "heading": "The Coastlines: Gateways to the World",
            "content":
                "Morocco’s long coastline allowed it to become a maritime hub. Ports connected Africa with Europe and the Middle East. Coastal access encouraged cultural diversity and global interaction.",
          },
          {
            "heading": "Civilization Follows Geography",
            "content":
                "History shows a clear pattern: where geography provides opportunity, civilization flourishes. Morocco is a living example of this principle. Nature is not separate from history — it is the foundation of it.",
          },
        ];

      case ArticleType.sustainability:
        return [
          {
            "heading": "Responsible Tourism",
            "content":
                "As tourism grows, sustainability becomes essential. Morocco promotes eco-tourism initiatives to protect natural landscapes while supporting local communities. Sustainable tourism ensures that economic growth does not damage cultural or environmental heritage.",
          },
          {
            "heading": "Eco-Friendly Lodging",
            "content":
                "Many regions now promote eco-lodges that use renewable energy and local materials. This reduces environmental impact while preserving traditional architecture.",
          },
          {
            "heading": "Cultural Preservation",
            "content":
                "Tourism can help preserve historical medinas, traditional crafts, and festivals. When managed responsibly, it strengthens community identity.",
          },
          {
            "heading": "The Future of Travel",
            "content":
                "Sustainable travel is not a trend — it is a necessity. Protecting Morocco’s landscapes and traditions ensures they remain meaningful for generations to come.",
          },
        ];

      case ArticleType.cultureReligion:
        return [
          {
            "heading": "A Mosaic of Cultures",
            "content":
                "Morocco is known for its rich cultural diversity shaped by centuries of interaction between Arab, Amazigh (Berber), African, and European civilizations. These influences can be seen in the country's language, architecture, music, and daily traditions.\n\nCities such as Fes, Marrakech, and Chefchaouen reflect this cultural blending through their historic medinas, markets, and craftsmanship.",
          },
          {
            "heading": "Religion and Spiritual Life",
            "content":
                "Islam plays a central role in Moroccan society, with the majority of the population practicing Sunni Islam. Mosques, call to prayer, and religious traditions are important parts of daily life.\n\nMorocco is also known for its history of religious coexistence, where Jewish and Christian communities have contributed to the country's cultural heritage.",
          },
          {
            "heading": "People and Traditions",
            "content":
                "Moroccan society values hospitality, family, and community. Traditional customs such as sharing mint tea, celebrating festivals, and maintaining strong family ties remain an important part of everyday life.\n\nClothing such as the djellaba and kaftan also represent cultural identity and heritage.",
          },
          {
            "heading": "Culture in Everyday Life",
            "content":
                "Moroccan culture is expressed through music, cuisine, architecture, and craftsmanship. Traditional dishes like couscous and tagine are central to social gatherings, while artisans continue to produce pottery, textiles, and mosaics that reflect centuries-old techniques.",
          },
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final sections = _getSections();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Stack(
              children: [
                Image.asset(
                  image,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 40,
                  left: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFFB08968),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Divider(),

                  const SizedBox(height: 24),

                  ...sections.map(
                    (section) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          section["heading"]!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          section["content"]!,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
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