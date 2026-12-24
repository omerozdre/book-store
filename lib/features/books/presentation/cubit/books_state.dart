import 'package:book_store/features/books/data/models/book_model.dart';

sealed class BooksState {
  const BooksState();
}

final class BooksInitial extends BooksState {
  const BooksInitial();
}

final class BooksLoading extends BooksState {
  const BooksLoading();
}

final class BooksLoaded extends BooksState {
  final List<Book> books;
  const BooksLoaded(this.books);
}

final class BooksError extends BooksState {
  final String message;
  const BooksError(this.message);
}

final class BooksEmpty extends BooksState {
  const BooksEmpty();
}
