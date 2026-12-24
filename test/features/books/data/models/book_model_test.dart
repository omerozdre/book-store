import 'package:book_store/features/books/data/models/book_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps both authors when the cover is missing', () {
    final book = Book.fromJson({
      'key': '/works/OL27448W',
      'title': 'The Lord of the Rings',
      'author_name': ['Author One', 'Author Two'],
    });

    expect(book.authorName, ['Author One', 'Author Two']);
    expect(book.coverI, isNull);
  });

  test('keeps the cover when the author field is missing', () {
    final book = Book.fromJson({
      'key': '/works/OL27448W',
      'title': 'The Lord of the Rings',
      'cover_i': 14625765,
    });

    expect(book.authorName, isNull);
    expect(book.coverI, 14625765);
  });
}
