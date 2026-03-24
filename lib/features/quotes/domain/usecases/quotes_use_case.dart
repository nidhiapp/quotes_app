import 'package:flutter_application_1/features/quotes/domain/entities/quote_entity.dart';
import 'package:flutter_application_1/features/quotes/domain/repository/quotes_repo.dart';

class QuotesUseCase {
  final QuotesRepo quotesRepo;
  QuotesUseCase(this.quotesRepo);
  Future <List<QuoteEntity>> call()async{
    return await quotesRepo.getQuotes();

  }
}