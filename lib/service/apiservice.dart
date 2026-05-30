import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:testdio/models/RespProducts.dart';

class ApiService{
Dio _dio=Dio();
final logger =Logger();
ApiService(){
  _dio.options.baseUrl="https://dummyjson.com";
  _dio.options.headers={"Accept":"application/json","Content-Type":"application/json"};
  _dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) {
      logger.i("url:${options.baseUrl}${options.path}");
      logger.i("Method:${options.method}");
      logger.i("Headers:${options.headers}");
      logger.i("data:${options.data}");
      handler.next(options);
    },
    onResponse: (response, handler) {
      logger.i("statuscode:${response.statusCode}");
      logger.i("data:${response.data}");
      handler.next(response);
    },
    onError: (error, handler) {
      logger.i("Err:${error.message}");
      logger.i("StackTrace:${error.message}");
      handler.next(error);
    },
  ));
}
Future<List<Products>?> getproducts() async {
  try{
    final response=await _dio.get("/products");
      if(response.statusCode==200){
        var resproducts=RespProducts.fromJson(response.data);
        return resproducts.products;
      }
  }catch(e){
    logger.e(e);
  }
}
}