import 'package:dio/dio.dart';
import 'package:luminar_machine_test_mocktest/model/RespProducts.dart';
import 'package:luminar_machine_test_mocktest/services/dio_clent.dart';

class Apiservice {
  late Dio dio;

  Apiservice() {
    dio = DioClent().dio;
  }

  Future<List<Products>> fetchProducts({required int skip, required int limit}) async {
    try{
      var response= await dio.get("/products",queryParameters: {
        "skip":skip,
        "limit":limit
      });

      if(response.statusCode==200){
        return RespProducts.fromJson(response.data).products??[];
      }

    }

    on DioException catch(e){
      throw Exception(e.toString());
    }
    catch(e){
      throw Exception(e);
    }
    return [];
  }

}
