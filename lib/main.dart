import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/quotes/data/datasources/quotes_remote_data_source.dart';
import 'package:flutter_application_1/features/quotes/data/repository_impl/quote_repo_impl.dart';
import 'package:provider/provider.dart';

import 'features/quotes/presentation/screens/quote_screen.dart';
import 'features/quotes/presentation/provider/quotes_provider.dart';
import 'features/quotes/domain/usecases/quotes_use_case.dart';

import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
  final dio = Dio();
  final remoteDataSource = QuotesRemoteDataSource(dio);

  final repository = QuotesRepoImpl(remoteDataSource); 

  final useCase = QuotesUseCase(repository);

  return QuotesProvider(useCase);
},
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ),
        ),
        home: const QuotesScreen(),
      ),
    );
  }
}