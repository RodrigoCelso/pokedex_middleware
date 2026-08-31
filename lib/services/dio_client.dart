import 'package:dio/dio.dart';

const String pokeApiBaseUrl = 'https://pokeapi.co/api/v2/';

Dio buildDioClient() {
  return Dio(BaseOptions(baseUrl: pokeApiBaseUrl));
}
