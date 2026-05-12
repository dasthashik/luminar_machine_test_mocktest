import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClent {
  late Dio dio;
DioClent(){
  dio=Dio();
  
  dio.options.baseUrl="https://dummyjson.com";
  dio.options.connectTimeout=const Duration(seconds: 10);
  dio.options.receiveTimeout=const Duration(seconds: 10);
  dio.interceptors.add(PrettyDioLogger(
    requestBody: true,
    responseBody: true,
    error: true,
    request: true
  ),
  );
}  
}