import 'package:dio/dio.dart';

const String pokeApiBaseUrl = 'https://pokeapi.co/api/v2/';

Dio buildDioClient() {
  return Dio(
    BaseOptions(
      baseUrl: pokeApiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}
