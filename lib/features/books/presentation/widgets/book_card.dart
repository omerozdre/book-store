import 'package:book_store/core/constants/app_strings.dart';
import 'package:book_store/features/books/data/models/book_model.dart';
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  const BookCard(this.book, {this.onTap, super.key});

  final Book book;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final coverUrl = book.mediumCoverUrl;

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: coverUrl == null
            ? const Icon(Icons.book)
            : Image.network(
                coverUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Icon(Icons.book),
              ),
        title: Text(book.title ?? AppStrings.unknownTitle),

        subtitle: Text(
          book.authorName.isEmpty
              ? AppStrings.unknownAuthor
              : book.authorName.join(', '),
        ),
      ),
    );
  }
}
