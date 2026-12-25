class Book {
  final String? key;
  final String? title;
  final List<String> authorName;
  final int? coverI;

  String? get mediumCoverUrl => coverI == null
      ? null
      : 'https://covers.openlibrary.org/b/id/$coverI-M.jpg';

  String? get largeCoverUrl => coverI == null
      ? null
      : 'https://covers.openlibrary.org/b/id/$coverI-L.jpg';

  const Book({
    this.key,
    this.title,
    this.authorName = const [],
    this.coverI,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final rawAuthors = json['author_name'];
    return Book(
      key: json['key'] as String?,
      title: json['title'] as String?,
      authorName: rawAuthors is List
          ? List<String>.unmodifiable(rawAuthors.whereType<String>())
          : const [],
      coverI: json['cover_i'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'title': title,
      'author_name': authorName,
      'cover_i': coverI,
    };
  }
}
