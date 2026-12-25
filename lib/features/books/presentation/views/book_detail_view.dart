import 'package:book_store/core/constants/app_strings.dart';
import 'package:book_store/features/books/data/models/book_model.dart';
import 'package:flutter/material.dart';

class BookDetailView extends StatelessWidget {
  const BookDetailView(this.book, {super.key});
  final Book book;
  @override
  Widget build(BuildContext context) {
    final coverUrl = book.largeCoverUrl;

    return Scaffold(
      appBar: AppBar(title: Text(book.title ?? AppStrings.bookDetailTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: coverUrl == null
                  ? const Icon(Icons.book, size: 120)
                  : Image.network(
                      coverUrl,
                      height: 240,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.book, size: 120),
                    ),
            ),
            const SizedBox(height: 16),
            Text(
              book.title ?? AppStrings.unknownTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              book.authorName.isEmpty
                  ? AppStrings.unknownAuthor
                  : book.authorName.join(', '),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
