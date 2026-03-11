import 'package:flutter/material.dart';

class CulturalEventScreen extends StatefulWidget {
  const CulturalEventScreen({super.key});

  @override
  State<CulturalEventScreen> createState() => _CulturalEventScreenState();
}

class _CulturalEventScreenState extends State<CulturalEventScreen> {

  int _currentMonth = DateTime.now().month - 1;

  final List<String> months = [
    'January','February','March','April','May','June',
    'July','August','September','October','November','December'
  ];

  final Map<int, List<Map<String, String>>> events = {
    0: [
      {
        'date': '12-13 January',
        'name': 'Yennayer',
        'location': 'Celebrated in various regions in Morocco',
        'desc': 
            'Yennayer is the Amazigh New Year celebrated on January 12 or 13 in Morocco and North Africa. It marks the start of the agriculture year and is celebrated with traditional food, music, and cultural events.',
      }
    ], // JANUARY
    1: [], // FEBRUARY
    2: [], // MARCH
    3: [], // APRIL
    4: [
      {
        'date': '4-7 May',
        'name': 'Rose Festival',
        'location': 'Celebrated in El Kelaa M\'Gouna',
        'desc': 
            'El Kelaa M\'Gouna is a small town in Morocco known as the "Valley of Roses." It is famous for its annual Rose Festival, where locals celebrate the harvest of Damask roses with parades, traditional music, and cultural events.'
      },
      {
        'date': '13-22 MaY',
        'name': 'Fes Festival of World Sacred Music',
        'location': 'Celebrated in Fes',
        'desc':
            'The Fes Festival of World Sacred Music is a prestigious annual event that brings together musicians, artists, and spiritual leaders from around the world. It celebrates the universal language of sacred music in the ancient city of Fes.',
      },
    ], // MAY
    5: [
      {
        'date': '19-27 June',
        'name': 'Mawazine Festival',
        'location': 'Celebrated in Rabat',
        'desc':
            'Mawazine is a giant music festival in Morocco featuring international and local stars, known for its mostly free concerts and lively atmosphere.',
      },
      {
        'date': '25-27 June',
        'name': 'Gnaoua & World Music Festival',
        'location': 'Celebrated in Essaouira',
        'desc':
            'The Gnaoua & World Music Festival is an annual cultural celebration held in the coastal city of Essaouira, Morocco, that serves as a bridge between ancestral African traditions and modern global sounds.',
      }
    ], // JUNE
    6: [
       {
        'date': '2-6 July',
        'name': 'National Popular Arts Festival',
        'location': 'Celebrated in Marrakech',
        'desc':
            'The National Popular Arts Festival (or Festival National des Arts Populaires - FNAP) is the oldest and one of the most prestigious festivals in Morocco. It serves as a grand celebration of the kingdom\'s intangible cultural heritage, showcasing diverse folklore from every corner of the country.',
      }
    ], // JULY
    7: [], // AUGUST
    8: [], // SEPTEMBER
    9: [
      {
      'date': 'Late October',
        'name': 'Erfoud Date Festival',
        'location': 'Celebrated in Erfoud',
        'desc':
            'The Erfoud Date Festival (also known as Guetna) is an annual three-day harvest celebration held every October in Erfoud, Morocco—the heart of the country\'s date-producing region.',
      },
    ], // OCTOBER
    10: [
      {
      'date': '14-16 November',
        'name': 'Marrakech Coffee & Tea Festival',
        'location': 'Celebrated in Marrakech',
        'desc':
            'The Marrakech Coffee & Tea Festival is the largest international event in Africa dedicated to the global cultures of coffee and tea. It serves as a comprehensive platform for both business professionals (B2B) and the general public (B2C) to celebrate heritage and innovation.',
      },
    ], // NOVEMBER
    11: [
      {
        'date': 'Early December',
        'name': 'Marrakech International Film Festival',
        'location': 'Celebrated in Marrakech',
        'desc':
            'The Marrakech International Film Festival (FIFM) is one of the most prestigious cinematic events in the Arab world and Africa. Established under the high patronage of King Mohammed VI, it serves as a major global crossroad for filmmakers from the East and West.',
      },
    ], // DECEMBER
  };

  void _previousMonth() {
    setState(() {
      _currentMonth = (_currentMonth - 1 + 12) % 12;
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = (_currentMonth + 1) % 12;
    });
  }

  @override
  Widget build(BuildContext context) {

    final monthEvents = events[_currentMonth] ?? [];

    return Scaffold(

      body: Stack(
        children: [

          /// BACKGROUND
          Positioned.fill(
            child: Image.asset(
              "assets/images/culture_bg.jpg",
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              children: [

                const SizedBox(height: 80), 

                _buildHeader(),

                const SizedBox(height: 20),

                _buildMonthNavigator(),

                const SizedBox(height: 20),

                Expanded(
                  child: monthEvents.isEmpty
                      ? _buildNoEvent()
                      : ListView.builder(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: monthEvents.length,
                          itemBuilder: (context, index) {
                            return _buildEventCard(monthEvents[index]);
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// HEADER
  Widget _buildHeader() {
  return SizedBox(
    height: 90,
    child: Stack(
      children: [

        /// BACK BUTTON
        Positioned(
          top: -16, 
          left: 10,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 22),
            onPressed: () => Navigator.pop(context),
          ),
        ),

        /// TITLE
        const Align(
          alignment: Alignment.bottomCenter,
          child: Text(
            "Culture Event",
            style: TextStyle(
              fontSize: 26,
              color: Color(0xFFB08968),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}

  /// MONTH NAVIGATOR
  Widget _buildMonthNavigator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [

          const Divider(
            color: Color(0xFFD4C5B2),
            thickness: 1,
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              GestureDetector(
                onTap: _previousMonth,
                child: const Text(
                  "<",
                  style: TextStyle(
                    fontSize: 24,
                    color: Color(0xFFB08968),
                  ),
                ),
              ),

              const SizedBox(width: 30),

              Text(
                months[_currentMonth],
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 30),

              GestureDetector(
                onTap: _nextMonth,
                child: const Text(
                  ">",
                  style: TextStyle(
                    fontSize: 24,
                    color: Color(0xFFB08968),
                  ),
                ),
              ),

            ],
          ),

          const SizedBox(height: 12),

          const Divider(
            color: Color(0xFFD4C5B2),
            thickness: 1,
          ),
        ],
      ),
    );
  }

  /// NO EVENT
  Widget _buildNoEvent() {
    return const Center(
      child: Text(
        "No Event This Month",
        style: TextStyle(
          fontSize: 16,
          color: Colors.black54,
        ),
      ),
    );
  }

  /// EVENT CARD
  Widget _buildEventCard(Map<String, String> event) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFF3EEE8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFD4C5B2),
          width: 0.6,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            event['date']!,
            style: const TextStyle(
              color: Color(0xFFB08968),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            event['name']!,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            event['location']!,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            event['desc']!,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}