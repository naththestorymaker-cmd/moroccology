import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:morocology/providers/saved_provider.dart';
import 'package:morocology/models/saved_item.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final savedProvider = context.watch<SavedProvider>();
    final savedItems = savedProvider.savedItems;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),

      /// HEADER
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Saved",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),

      /// BODY
      body: savedItems.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [

                  Icon(
                    Icons.bookmark_border,
                    size: 70,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 14),

                  Text(
                    "No saved items yet",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Start saving places you want to visit",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),

                ],
              ),
            )

          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: savedItems.length,
              itemBuilder: (context, index) {
                final item = savedItems[index];

                return Dismissible(
                  key: Key(item.id),
                  direction: DismissDirection.endToStart,

                  background: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade400,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  onDismissed: (_) {
                    savedProvider.toggleSaved(item);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${item.title} removed"),
                        action: SnackBarAction(
                          label: "Undo",
                          onPressed: () {
                            savedProvider.toggleSaved(item);
                          },
                        ),
                      ),
                    );
                  },

                  child: _buildSavedCard(item),
                );
              },
            ),
    );
  }

  Widget _buildSavedCard(SavedItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE6D9C8),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item.image,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  item.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}