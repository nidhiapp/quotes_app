import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/quotes/data/models/quotes_model.dart';

class QuotesRemoteDataSource {
  final Dio dio;
  QuotesRemoteDataSource(this.dio);
  Future <List<QuotesModel>> getQuotes()async{
    final response = await dio.get("https://dummyjson.com/quotes");
    final List data = response.data['quotes'];
    debugPrint("----quotes respinse $response");
  return data.map((e) => QuotesModel.fromJson(e) ).toList(); 
   }

}