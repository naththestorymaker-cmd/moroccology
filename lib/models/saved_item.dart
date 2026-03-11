enum SavedType {
  destination,
  article,
  cuisine,
  package,
}

class SavedItem {
  final String id;
  final String title;
  final String description;
  final String image;
  final SavedType type;

  SavedItem({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.type,
  });
}