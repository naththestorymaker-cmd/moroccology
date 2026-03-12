import 'package:flutter/material.dart';
import 'package:morocology/screens/quick/food_detail_screen.dart';

class MoroccanCuisineScreen extends StatelessWidget {
  const MoroccanCuisineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foods = [
      {
        'key': 'maakouda',
        'title': 'Maakouda',
        'description':
            'Crispy potato fritters seasoned with cumin, paprika, and fresh herbs. (Tap to see more)',
        'image': 'assets/images/maakouda.jpg',
        'time': '3 hrs',
        'servings': '4 servings',
        'label': 'Appetizer',

        'ingredients': [
          '4 potatoes',
          '2 cloves garlic',
          '1 tsp cumin',
          '1 tsp paprika',
          'Fresh parsley',
          'Salt',
          'Olive oil'
        ],

        'calories': '210',
        'protein': '4g',
        'carbs': '30g',
        'fat': '8g',
      },
      {
        'key': 'lambTagine',
        'title': 'Lamb Tagine With Prunes',
        'description':
            'Slow-cooked lamb with prunes, almonds, and warm Moroccan spices. (Tap to see more)',
        'image': 'assets/images/lamb.jpg',
        'time': '5 hrs',
        'servings': '2 servings',
        'label': 'Main Dish',

        'ingredients': [
          '500g lamb',
          '1 onion',
          '1 tsp cinnamon',
          '1 tsp turmeric',
          'Handful of prunes',
          'Almonds',
          'Olive oil'
        ],

        'calories': '520',
        'protein': '38g',
        'carbs': '22g',
        'fat': '28g',
      },
      {
        'key': 'mintTea',
        'title': 'Maghrebi Mint Tea',
        'description':
            'Traditional Moroccan green tea brewed with fresh mint and sugar. (Tap to see more)',
        'image': 'assets/images/maghrebi.jpg',
        'time': '15 min',
        'servings': '3 servings',
        'label': 'Drink',

        'ingredients': [
          '1 tsp green tea',
          'Fresh mint leaves',
          '2 tsp sugar',
          'Hot water'
        ],

        'calories': '80',
        'protein': '0g',
        'carbs': '20g',
        'fat': '0g',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Moroccan Cuisine",
          style: TextStyle(
            color: Color(0xFFB08968),
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];
          return _buildFoodCard(context, food);
        },
      ),
    );
  }

  Widget _buildFoodCard(BuildContext context, Map<String, dynamic> food) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(20),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FoodDetailScreen(
                foodKey: food["key"],
              ),
            ),
          );
        },

        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Stack(
                  children: [

                    Image.asset(
                      food['image'],
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    Positioned(
                      top: 14,
                      right: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB08968),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          food['label'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 16,
                            color: Colors.grey.shade600),
                        const SizedBox(width: 6),

                        Text(
                          food['time'],
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Icon(Icons.restaurant,
                            size: 16,
                            color: Colors.grey.shade600),
                        const SizedBox(width: 6),

                        Text(
                          food['servings'],
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Text(
                      food['title'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      food['description'],
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        height: 1.4,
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