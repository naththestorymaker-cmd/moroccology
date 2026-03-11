import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {

  late VideoPlayerController _controller;
  bool showControls = true;

  final List<Map<String, dynamic>> moroccoInfo = [
    {
      "title": "Geography & Climate",
      "icon": Icons.landscape,
      "desc":
          "Located in Northwest Africa bordering Algeria and Mauritania. Climate varies from Mediterranean in the north to hot desert in the south."
    },
    {
      "title": "Government",
      "icon": Icons.account_balance,
      "desc":
          "Morocco is a semi-constitutional monarchy with the King as Head of State and the Prime Minister as Head of Government."
    },
    {
      "title": "Culture & Language",
      "icon": Icons.translate,
      "desc":
          "Official languages are Arabic and Berber. French is widely used in business and communication."
    },
    {
      "title": "Tourist Destinations",
      "icon": Icons.location_on,
      "desc":
          "Famous for historic cities like Fez and Marrakech, the blue city Chefchaouen and the Sahara Desert."
    },
    {
      "title": "Economy & Tourism",
      "icon": Icons.trending_up,
      "desc":
          "Tourism is one of Morocco's top industries supported by cuisine, history and cultural heritage."
    },
    {
      "title": "History",
      "icon": Icons.museum,
      "desc":
          "Founded in 788 AD by Idris I. Morocco became a major center of Islamic culture and education."
    },
  ];

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(
      "assets/videos/moroccology.mp4",
    )..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              _buildHeader(),

              const SizedBox(height: 20),

              _buildVideo(),

              const SizedBox(height: 30),

              const Center(
                child: Text(
                  "About Morocco",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Morocco is a Kingdom in North Africa renowned for its fusion of Arab, Berber and European cultures. "
                "The country offers breathtaking landscapes ranging from the Sahara Desert to the Atlas Mountains "
                "and the Atlantic and Mediterranean coastlines.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 30),

              _buildInfoGrid(),

              const SizedBox(height: 40),

              _buildQuote(),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Center(
      child: Text(
        "Moroccology",
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w500,
          color: Color(0xFFB08968),
        ),
      ),
    );
  }

  Widget _buildVideo() {

    if (!_controller.value.isInitialized) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          showControls = !showControls;
        });
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          alignment: Alignment.center,
          children: [

            AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),

            if (showControls)
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_controller.value.isPlaying) {
                      _controller.pause();
                    } else {
                      _controller.play();
                    }
                  });
                },
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black45,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
              ),

            if (showControls)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: VideoProgressIndicator(
                  _controller,
                  allowScrubbing: true,
                  colors: const VideoProgressColors(
                    playedColor: Color(0xFFE07A1F),
                    bufferedColor: Colors.white54,
                    backgroundColor: Colors.black26,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoGrid() {

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),

      itemCount: moroccoInfo.length,

      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),

      itemBuilder: (context, index) {

        final item = moroccoInfo[index];

        return Container(
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Icon(
                item["icon"],
                color: const Color(0xFFE07A1F),
                size: 26,
              ),

              const SizedBox(height: 10),

              Text(
                item["title"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 6),

              Expanded(
                child: Text(
                  item["desc"],
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuote() {

    return const Center(
      child: Text(
        '"Morocco offers an exotic blend of ancient tradition and modern comfort, making it a compelling destination for travelers worldwide."',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontStyle: FontStyle.italic,
          color: Colors.black54,
        ),
      ),
    );
  }
}