import 'package:dio/dio.dart';
import 'package:riverpod/data/model/joks_models.dart';

final dio=Dio();
  Future<Joke> fetchJokes() async{
    final response = await dio.get<Map<String,Object?>>(
      "https://official-joke-api.appspot.com/random_joke"
    );
    return Joke.fromJson(response.data!);
  }