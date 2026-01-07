import 'package:dio/dio.dart';

class ApiService{
  final Dio _dio = Dio();

  Future<Response> fetchData() async {
    try{
    final response = await _dio.get('https://jsonplaceholder.typicode.com/posts');
    return response;
    }catch(error){
      rethrow;
    }
   
  }
}