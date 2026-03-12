import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:video_player/video_player.dart';

class NatureExplorerScreen extends StatefulWidget {
  const NatureExplorerScreen({super.key});

  @override
  State<NatureExplorerScreen> createState() => _NatureExplorerScreenState();
}

class _NatureExplorerScreenState extends State<NatureExplorerScreen> {
  int selectedTab = 0;

  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();

    _videoController = VideoPlayerController.asset("assets/videos/morocco.mp4")
      ..initialize().then((_) {
        _videoController.setLooping(true);
        _videoController.setVolume(0);
        _videoController.play();

        setState(() {});
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),

      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            _buildTabBar(),

            Expanded(child: selectedTab == 0 ? _buildGeography() : _buildMap()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),

          const Expanded(
            child: Text(
              "Nature Explorer",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(width: 48),
        ],
      ),
    );
  }

  // ============= TAB GEOGRAPHY / MAP ============= //
  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),

      child: Container(
        height: 52,
        padding: const EdgeInsets.all(6),

        decoration: BoxDecoration(
          color: const Color(0xFFE5E2DD),
          borderRadius: BorderRadius.circular(30),
        ),

        child: Row(children: [_tabItem("Geography", 0), _tabItem("Map", 1)]),
      ),
    );
  }

  Widget _tabItem(String title, int index) {
    final isSelected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),

          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFB08968) : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),

          alignment: Alignment.center,

          child: Text(
            title,

            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGeography() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),

          _buildHeroVideo(),

          const SizedBox(height: 24),

          _buildQuickStats(),

          const SizedBox(height: 24),

          _buildInfoCard(
            icon: Icons.map,
            iconColor: Colors.blue,
            title: "Area & Boundaries",
            content:
                "Total Area: 710,850 km²\n\n"
                "Land Boundaries:\n"
                "• Algeria\n"
                "• Western Sahara\n\n"
                "Sea Boundaries:\n"
                "• Atlantic Ocean\n"
                "• Mediterranean Sea",
          ),

          // ========================= LANDFORM CARD =============== //
          _buildInfoCard(
            icon: Icons.location_on,
            iconColor: Colors.green,
            title: "Geographic Location",
            content:
                "Morocco is located in North Africa.\n\n"
                "Latitude: 21°—36° North\n"
                "Longitude: 1°—13° West",
          ),

          const SizedBox(height: 24),

          const Text(
            "Major Landforms",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          _buildLandformCard(
            image: "assets/images/atlas_mountains.jpg",
            title: "Mountains & Mountain Ranges",
            description:
                "The Atlas Mountains dominate Morocco's landscape. Mount Toubkal is the highest peak in North Africa.",
          ),

          _buildLandformCard(
            image: "assets/images/rif_hills.jpg",
            title: "Hills & Highlands",
            description:
                "Hills and highlands appear across northern Morocco, especially in the Rif Mountains.",
          ),

          _buildLandformCard(
            image: "assets/images/atlas_plateau.jpg",
            title: "Plateaus",
            description:
                "Central Morocco contains several plateaus supporting agriculture and rural settlements.",
          ),

          _buildLandformCard(
            image: "assets/images/atlantic_plains.jpg",
            title: "Plains",
            description:
                "Fertile coastal plains stretch along the Atlantic Ocean where many cities and farms exist.",
          ),

          const SizedBox(height: 24),

          _buildClimateInfographics(),

          const SizedBox(height: 24),

          _buildClimateZones(),

          const SizedBox(height: 24),

          _buildKeyFacts(),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ==================== HERO VIDEO ===================== //
  Widget _buildHeroVideo() {
    if (!_videoController.value.isInitialized) {
      return Container(
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Colors.grey[300],
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),

      child: SizedBox(
        height: 180,

        child: Stack(
          children: [
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _videoController.value.size.width,
                  height: _videoController.value.size.height,
                  child: VideoPlayer(_videoController),
                ),
              ),
            ),

            Container(color: Colors.black.withOpacity(0.35)),

            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.public, color: Colors.white, size: 40),

                  SizedBox(height: 10),

                  Text(
                    "Morocco's Geographic Diversity",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "From mountains to deserts, Morocco spans diverse landscapes.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== QUICK STATUS ================== //
  Widget _buildQuickStats() {
    return Row(
      children: [
        _statItem("Area", "710k km²"),
        _statItem("Coast", "1,835 km"),
        _statItem("Highest", "4167 m"),
      ],
    );
  }

  Widget _statItem(String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFFB08968),
              ),
            ),

            const SizedBox(height: 4),

            Text(title),
          ],
        ),
      ),
    );
  }

  // ===================== INFORMATION CARD ================== //
  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor),

              const SizedBox(width: 10),

              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(content, style: const TextStyle(height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildLandformCard({
    required String image,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      height: 180,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),

        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),

          gradient: LinearGradient(
            colors: [Colors.transparent, Colors.black.withOpacity(0.7)],

            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            Text(
              description,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ======================= CLIMATE INFOGRAPHICS ================ //
Widget _buildClimateInfographics() {

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "Climate Overview",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 16),

      Row(
        children: [
          Expanded(
            child: _galleryItem("assets/images/cuaca_bulanan.jpg"),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _galleryItem("assets/images/cuaca_terbaik.jpg"),
          ),
        ],
      ),
    ],
  );
}

Widget _galleryItem(String image) {
  return GestureDetector(
    onTap: () {
      _openFullImage(image);
    },
    child: Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
    ),
  );
}

void _openFullImage(String image) {
  showDialog(
    context: context,
    barrierColor: Colors.black87,
    builder: (context) {
      return GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Center(
          child: InteractiveViewer(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(image),
              ),
            ),
          ),
        ),
      );
    },
  );
}

  // ========================= CLIMATE ZONES ==================== //
  Widget _buildClimateZones() {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),

      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Climate Zones",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 18),

          _ProgressRow("Mediterranean", 0.4, Color(0xFF4A90E2)),
          _ProgressRow("Semi-Arid", 0.3, Color(0xFFF5A623)),
          _ProgressRow("Desert", 0.25, Color(0xFFF8C12D)),
          _ProgressRow("Alpine", 0.05, Color(0xFF9B9B9B)),
        ],
      ),
    );
  }

  Widget _buildKeyFacts() {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEADFD4), Color(0xFFD6DBE0)],
        ),

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Key Geographic Facts",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          _factItem(Icons.public, "Total Area", "710,850 km²"),

          const SizedBox(height: 16),

          _factItem(Icons.waves, "Coastline", "1,835 km"),

          const SizedBox(height: 16),

          _factItem(Icons.terrain, "Highest Point", "Toubkal 4,167 m"),

          const SizedBox(height: 16),

          _factItem(
            Icons.water_drop,
            "Major Rivers",
            "5 (Moulouya, Sebou, etc.)",
          ),
        ],
      ),
    );
  }

  Widget _factItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: const Color(0xFFEADFD4),
            borderRadius: BorderRadius.circular(12),
          ),

          child: Icon(icon, color: const Color(0xFFB08968)),
        ),

        const SizedBox(width: 14),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),

            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  //=================== MAP =====================//
  Widget _buildMap() {
    return FlutterMap(
      options: const MapOptions(
        initialCenter: LatLng(31.7917, -7.0926),
        initialZoom: 6,
      ),

      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.de/{z}/{x}/{y}.png',
          userAgentPackageName: 'morocology.app',
        ),
      ],
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String title;
  final double value;
  final Color color;

  const _ProgressRow(this.title, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(title), Text("${(value * 100).toInt()}%")],
          ),

          const SizedBox(height: 8),

          LinearProgressIndicator(
            value: value,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: const Color(0xFFE7E3DE),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ],
      ),
    );
  }
}