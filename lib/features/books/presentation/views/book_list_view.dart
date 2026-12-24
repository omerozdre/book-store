import 'package:book_store/features/books/presentation/cubit/books_cubit.dart';
import 'package:book_store/features/books/presentation/cubit/books_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookListView extends StatefulWidget {
  const BookListView({super.key});

  @override
  State<BookListView> createState() => _BookListViewState();
}

class _BookListViewState extends State<BookListView> {
  final _title = 'Book Store';
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    context.read<BooksCubit>().fetchBooks(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onSubmitted: (value) => _search(),
            ),
          ),
          Expanded(
            child: BlocBuilder<BooksCubit, BooksState>(
              builder: (context, state) {
                return switch (state) {
                  BooksInitial() => const Center(
                    child: Text('Bir kitap arayın'),
                  ),
                  BooksLoading() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  BooksEmpty() => const Center(child: Text('Sonuç bulunamadı')),
                  BooksError(message: final message) => Center(
                    child: Text(
                      message,
                    ), // + Tekrar dene butonu (onPressed: _search)
                  ),
                  BooksLoaded(books: final books) => ListView.builder(
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];
                      return Card(
                        child: ListTile(
                          title: Text(book.title ?? 'İsimsiz kitap'),
                          // subtitle: yazarlar, leading: kapak veya ikon
                        ),
                      );
                    },
                  ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}
