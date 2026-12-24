import 'package:book_store/features/books/data/models/book_model.dart';
import 'package:dio/dio.dart';

class BooksApiService {
  final Dio _dio;

  BooksApiService(this._dio);

  Future<List<Book>> searchBooks(String query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/search.json',
      queryParameters: {
        'q': query,
        'fields': 'key,title,author_name,cover_i',
        'limit': 10,
      },
    );
    final body = response.data;
    if (body == null) {
      throw const FormatException('API yanıt gövdesi boş geldi.');
    }

    final docs = body['docs'];
    if (docs is! List) {
      throw const FormatException('Beklenen "docs" listesi bulunamadı.');
    }

    return docs
        .whereType<Map<String, dynamic>>()
        .map(Book.fromJson)
        .toList();
  }
}
