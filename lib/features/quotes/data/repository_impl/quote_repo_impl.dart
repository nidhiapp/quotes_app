import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/quotes/data/datasources/quotes_remote_data_source.dart';
import 'package:flutter_application_1/features/quotes/domain/entities/quote_entity.dart';
import 'package:flutter_application_1/features/quotes/domain/repository/quotes_repo.dart';

class QuotesRepoImpl implements QuotesRepo {
  final QuotesRemoteDataSource remoteDataSource;
  QuotesRepoImpl(this.remoteDataSource);
  @override
    Future<List<QuoteEntity>> getQuotes()async{
    try{
         final result = await remoteDataSource.getQuotes();
    return result.map((e)=> e.toEntity()).toList();

    }catch(e){
      debugPrint("Error while fetching quotes ${e.toString()}");
      throw Exception("failed to ftech quotes");
    }
 
   }
}