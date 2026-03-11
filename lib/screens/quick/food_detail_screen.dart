import 'package:flutter/material.dart';

class FoodDetailScreen extends StatelessWidget {
  final String foodKey;

  const FoodDetailScreen({super.key, required this.foodKey});

  Map<String, dynamic> getFood() {
    final foods = {

      /// ================= MAKOUDA =================
      "maakouda": {
        "title": "Maakouda",
        "image": "assets/images/maakouda.jpg",
        "desc":
            "Crispy Moroccan potato fritters seasoned with cumin, paprika, and fresh herbs.",

        "gastronomy":
            "Maakouda is one of Morocco's most beloved street foods, commonly sold by vendors in busy markets and street stalls. "
            "Made from mashed potatoes mixed with garlic, cumin, turmeric, cilantro, and aromatic spices, the mixture is shaped into patties and deep fried until golden and crispy.\n\n"
            "The dish reflects the culinary traditions of North Africa, particularly the Berber and Maghrebi food culture where simple ingredients are transformed through spices and frying techniques. "
            "Maakouda is typically eaten as a snack, appetizer, or even used as a filling inside Moroccan bread sandwiches.\n\n"
            "A popular accompaniment to Maakouda is **Harissa sauce**, a famous North African chili paste originally from Tunisia but widely used across Morocco. "
            "Harissa is made from roasted red peppers, garlic, olive oil, cumin, coriander, and caraway seeds. "
            "Its spicy and aromatic flavor enhances the mild taste of potatoes and adds a signature heat to the dish.",

        "recipe": [
          [1, "Potato", "350", "gr", ""],
          [2, "Onion", "250", "gr", ""],
          [3, "Garlic", "20", "gr", ""],
          [4, "Turmeric powder", "10", "gr", ""],
          [5, "Cumin powder", "10", "gr", ""],
          [6, "Cilantro", "5", "gr", ""],
        ],

        "nutrition": [
          ["Energi (Kalori)", "641 kcal", "32%"],
          ["Lemak", "21.2 g", "30%"],
          ["Protein", "58.4 g", "18%"],
          ["Karbohidrat", "304 g", "40%"],
          ["Serat", "192 g", "25%"],
          ["Gula", "45 g", "20%"],
        ]
      },

      /// ================= LAMB TAGINE =================
      "lambTagine": {
        "title": "Lamb Tagine With Prunes",
        "image": "assets/images/lamb.jpg",
        "desc":
            "Slow-cooked lamb with prunes, almonds, and warm Moroccan spices.",

        "gastronomy":
            "The philosophy of Lamb Tagine reflects the culinary traditions of North Africa, symbolizing togetherness, hospitality, and respect for ingredients. "
            "Cooked slowly in a traditional clay pot called a tagine, the dish emphasizes patience and harmony between tender lamb meat and aromatic spices.\n\n"
            "Lamb tagine is a traditional slow-cooked stew from Morocco and the wider Maghreb region. "
            "It combines lamb shoulder with spices such as cumin, cinnamon, ginger, and turmeric, often balanced with sweet ingredients like prunes or dates and sometimes almonds.\n\n"
            "Historically, the dish traces its roots to the Berber tribes of North Africa including Morocco, Algeria, and Tunisia. "
            "The cooking technique dates back centuries and similar dishes appear in stories from the Abbasid period, including accounts connected to the court of Caliph Harun al-Rashid in the 9th century.\n\n"
            "Over time, Lamb Tagine became a symbol of Moroccan hospitality and communal dining, frequently served during family gatherings and celebrations.",

        "recipe": [
          [1, "Lamb", "500", "gr", "Cube"],
          [2, "Honey", "21", "gr", ""],
          [3, "Ginger", "4", "gr", "Chop"],
          [4, "Mix Moroccan seasoning", "27", "gr", ""],
          [5, "Turmeric powder", "4", "gr", ""],
          [6, "Cumin powder", "8", "gr", ""],
          [7, "Cinnamon powder", "8", "gr", ""],
          [8, "Butter", "7", "gr", ""],
          [9, "Olive oil", "15", "ml", ""],
          [10, "Garlic", "15", "gr", "Chop"],
        ],

        "nutrition": [
          ["Energi (Kalori)", "520 kcal", "26%"],
          ["Protein", "38 g", "30%"],
          ["Karbohidrat", "22 g", "10%"],
          ["Lemak", "28 g", "35%"],
        ]
      },

      /// ================= MINT TEA =================
      "mintTea": {
        "title": "Maghrebi Mint Tea",
        "image": "assets/images/maghrebi.jpg",
        "desc":
            "Traditional Moroccan green tea brewed with fresh mint and sugar.",

        "gastronomy":
            "Long before the rise of European colonial powers, Morocco occupied a strategic crossroads connecting Mediterranean, Saharan, and Islamic trade routes. "
            "Although tea originated in China and was consumed since the Shang dynasty around 1500 BCE, its arrival in the Maghreb reflects the vast trading networks of the early Islamic world.\n\n"
            "By the 7th century, Arab and Muslim merchants dominated trade across the Indian Ocean, Red Sea, and Mediterranean, linking China, Arabia, East Africa, and North Africa. "
            "These networks carried goods, knowledge, and cultural practices. Historian Xinru Liu in *The Silk Road in World History* highlights tea as one of the commodities circulating along these routes.\n\n"
            "Morocco's connection with Arabia facilitated the introduction of tea as early as the 9th century. "
            "The Moroccan term **Atay (أتاي)** derives from the Min dialect word 'te' from southern China rather than 'cha', reflecting maritime trade routes.\n\n"
            "Today Moroccan mint tea represents hospitality and social connection. "
            "Tea is traditionally poured from a height to create foam and served to guests as a symbol of friendship and respect.",

        "recipe": [
          [1, "Green tea powder", "10", "gr", ""],
          [2, "Boiling water", "400", "ml", ""],
          [3, "Fresh mint leaves", "10", "gr", ""],
          [4, "Sugar", "30", "gr", ""],
          [5, "Mint syrup", "5", "ml", ""],
        ],

        "nutrition": [
          ["Energi (Kalori)", "76 kcal", "3%"],
          ["Gula", "15 g", "10%"],
        ]
      }
    };

    return foods[foodKey]!;
  }

  @override
  Widget build(BuildContext context) {
    final food = getFood();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F1EB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFEDE6DE),
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          food["title"],
          style: const TextStyle(color: Colors.black),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HERO IMAGE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  food["image"],
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// DESCRIPTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                food["desc"],
                style: const TextStyle(fontSize: 15, height: 1.6),
              ),
            ),

            const SizedBox(height: 24),

            /// GASTRONOMY
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ExpansionTile(
                  leading: const Icon(
                    Icons.restaurant_menu,
                    color: Color(0xFFD08A45),
                  ),
                  title: const Text(
                    "Gastronomy Insight",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(
                        food["gastronomy"],
                        style: const TextStyle(height: 1.6, fontSize: 14),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            /// RECIPE TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFD08A45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  "Recipe — ${food["title"]}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// RECIPE TABLE
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Table(
                  border: TableBorder(
                    horizontalInside: BorderSide(
                      color: Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  columnWidths: const {
                    0: FixedColumnWidth(40),
                    1: FixedColumnWidth(200),
                    2: FixedColumnWidth(80),
                    3: FixedColumnWidth(100),
                    4: FixedColumnWidth(120),
                  },
                  children: [
                    const TableRow(children: [
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("#",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("BAHAN",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("QTY",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("SATUAN",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("NOTE",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ]),
                    ...food["recipe"].map<TableRow>((row) {
                      return TableRow(children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[0].toString()),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[1]),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[2]),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[3]),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[4]),
                        ),
                      ]);
                    }).toList(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// NUTRITION TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFD08A45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  "Nutrition Information",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// NUTRITION TABLE
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Table(
                  border: TableBorder(
                    horizontalInside: BorderSide(
                      color: Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  columnWidths: const {
                    0: FixedColumnWidth(220),
                    1: FixedColumnWidth(120),
                    2: FixedColumnWidth(80),
                  },
                  children: [
                    const TableRow(children: [
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("Komponen Gizi",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("Kandungan",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("% AKG",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ]),
                    ...food["nutrition"].map<TableRow>((row) {
                      return TableRow(children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[0]),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[1]),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(row[2]),
                        ),
                      ]);
                    }).toList(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}