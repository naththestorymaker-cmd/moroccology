import 'package:flutter/material.dart';
import 'package:page_flip/page_flip.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class EbookFlipScreen extends StatefulWidget {
  const EbookFlipScreen({super.key});

  @override
  State<EbookFlipScreen> createState() => _EbookFlipScreenState();
}

class _EbookFlipScreenState extends State<EbookFlipScreen> {

  final GlobalKey<PageFlipWidgetState> _pageFlipKey =
      GlobalKey<PageFlipWidgetState>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF8F5F2),

      appBar: AppBar(
        title: const Text("Morocco Matters"),
        backgroundColor: const Color(0xFFF8F5F2),
        elevation: 0,
      ),

      body: PageFlipWidget(

        key: _pageFlipKey,

        children: [

          _coverPage(),

          _pdfPage(),

        ],
      ),
    );
  }

  /// COVER PAGE
  Widget _coverPage() {
    return Container(

      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/morocco_matters.jpg"),
          fit: BoxFit.cover,
        ),
      ),

      child: Container(
        padding: const EdgeInsets.all(30),
        color: Colors.black.withOpacity(0.6),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [

            Text(
              "Morocco Matters",
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 12),

            Text(
              "The Collaborative Travel Guide.",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            SizedBox(height: 24),

            Text(
              "Created by students from\nPPLG • DKV • Culinary • Hospitality • Accounting",
              style: TextStyle(
                color: Colors.white60,
                fontSize: 14,
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Swipe to flip the page ➝",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// PDF PAGE
  Widget _pdfPage() {

    return Container(
      color: Colors.white,

      child: SfPdfViewer.asset(
        "assets/e-book/ebook maroko (3).pdf",
      ),
    );
  }
}