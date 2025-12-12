class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final double rating;
  final int pages;
  final String description;
  final String coverColor;
  final int lastReadPage;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.rating,
    required this.pages,
    required this.description,
    required this.coverColor,
    required this.lastReadPage,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      category: json['category'],
      rating: (json['rating'] as num).toDouble(),
      pages: json['pages'],
      description: json['description'],
      coverColor: json['coverColor'],
      lastReadPage: json['lastReadPage'],
    );
  }
}