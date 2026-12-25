import 'package:book_store/core/constants/app_strings.dart';
import 'package:book_store/core/network/dio_client.dart';
import 'package:book_store/features/books/data/repositories/books_repository.dart';
import 'package:book_store/features/books/data/services/books_api_service.dart';
import 'package:book_store/features/books/presentation/cubit/books_cubit.dart';
import 'package:book_store/features/books/presentation/views/book_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  runApp(const MyApp());
  //final service = BooksApiService(dio);
  // await service.searchBooks('the lord of the rings');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = BooksApiService(dio);
    final repository = BooksRepository(apiService);

    return MaterialApp(
      title: AppStrings.appTitle,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: BlocProvider(
        create: (_) => BooksCubit(repository),
        child: const BookListView(),
      ),
    );
  }
}
