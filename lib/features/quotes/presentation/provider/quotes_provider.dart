import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/quotes/domain/entities/quote_entity.dart';
import 'package:flutter_application_1/features/quotes/domain/usecases/quotes_use_case.dart';

class QuotesProvider  extends ChangeNotifier{
  final QuotesUseCase quotesUseCase;

   List<QuoteEntity> quote =[];
   bool isLoading = false;
   QuotesProvider(this.quotesUseCase);

   Future <void> fetchQuotes()async{
    isLoading = true;
    notifyListeners();
    quote = await quotesUseCase();
    isLoading = false;
    notifyListeners();

   }
}