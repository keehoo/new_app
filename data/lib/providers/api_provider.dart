import 'package:dio/dio.dart';

class ApiProvider {

  //TODO: @kubicki - dio should be private
  final Dio dio;

  ApiProvider({required this.dio});

  Future<dynamic> get(String path) {
    return dio.get(path);
  }

}