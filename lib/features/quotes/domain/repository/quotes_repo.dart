
import 'package:flutter_application_1/features/quotes/domain/entities/quote_entity.dart';

abstract class QuotesRepo {

    Future<List<QuoteEntity>> getQuotes();
}