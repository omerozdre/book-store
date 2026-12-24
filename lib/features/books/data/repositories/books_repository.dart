import 'package:book_store/features/books/data/models/book_model.dart';
import 'package:book_store/features/books/data/services/books_api_service.dart';

class BooksRepository {
  final BooksApiService _apiService;

  BooksRepository(this._apiService);

  Future<List<Book>> searchBooks(String query) async {
    final trimedQuery = query.trim();
    if (trimedQuery.isEmpty) return const [];
    return _apiService.searchBooks(trimedQuery);
  }
}
