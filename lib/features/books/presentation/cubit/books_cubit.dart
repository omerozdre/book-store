import 'package:book_store/core/constants/app_strings.dart';
import 'package:book_store/features/books/data/repositories/books_repository.dart';
import 'package:book_store/features/books/presentation/cubit/books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksCubit extends Cubit<BooksState> {
  final BooksRepository _repository;
  BooksCubit(this._repository) : super(BooksInitial());

  Future<void> fetchBooks(String query) async {
    if (query.trim().isEmpty) {
      emit(BooksInitial());
      return;
    }
    emit(const BooksLoading());
    try {
      final books = await _repository.searchBooks(query);
      if (books.isEmpty) {
        emit(BooksEmpty());
      } else {
        emit(BooksLoaded(books));
      }
    } catch (_) {
      emit(const BooksError(AppStrings.loadBooksError));
    }
  }
}
