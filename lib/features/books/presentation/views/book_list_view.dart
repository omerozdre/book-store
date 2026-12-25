import 'package:book_store/core/constants/app_strings.dart';
import 'package:book_store/core/extensions/navigation_extension.dart';
import 'package:book_store/features/books/presentation/cubit/books_cubit.dart';
import 'package:book_store/features/books/presentation/cubit/books_state.dart';
import 'package:book_store/features/books/presentation/views/book_detail_view.dart';
import 'package:book_store/features/books/presentation/widgets/book_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookListView extends StatefulWidget {
  const BookListView({super.key});

  @override
  State<BookListView> createState() => _BookListViewState();
}

class _BookListViewState extends State<BookListView> {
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
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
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
                    child: Text(AppStrings.searchHint),
                  ),
                  BooksLoading() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  BooksEmpty() => const Center(
                    child: Text(AppStrings.emptyBooks),
                  ),
                  BooksError(message: final message) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(message),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _search,
                          child: const Text(AppStrings.retry),
                        ),
                      ],
                    ),
                  ),
                  BooksLoaded(books: final books) => ListView.builder(
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];
                      return BookCard(
                        book,
                        onTap: () => context.pushPage(BookDetailView(book)),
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
