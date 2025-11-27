class Category {
  final String id;
  final String name;
  final String imagePath;

  Category({
    required this.id,
    required this.name,
    required this.imagePath,
  });

  factory Category.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Category(
      id: documentId,
      name: data['name'] ?? 'Unnamed',
      imagePath: 'assets/images/${data['photo'] ?? 'default.jpg'}',
    );
  }
}
