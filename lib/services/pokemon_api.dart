import 'package:dio/dio.dart';

class PokemonApi {
  final Dio _dio;

  PokemonApi({required this._dio});

  Future<List<dynamic>> getList({int limit = 30, int offset = 0}) async {
    Response response = await _dio.get('pokemon?limit=$limit&offset=$offset');
    return response.data['results'];
  }

  Future<Map<String, dynamic>> getDetail(String name) async {
    Response response = await _dio.get('pokemon/$name');
    return response.data;
  }
}
