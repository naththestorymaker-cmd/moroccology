import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class EbookReaderScreen extends StatelessWidget {
  const EbookReaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Morocco Matters"),
      ),

      body: SfPdfViewer.asset(
        "assets/e-book/ebook maroko (3).pdf",
      ),
    );
  }
}