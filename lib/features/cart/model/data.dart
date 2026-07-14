import 'package:dio/dio.dart';

class CartData {
  final Dio dio = Dio();

  Future<dynamic> addCart({required String id}) async {
    var response = await dio.post(
      "https://elwekala.onrender.com/cart/add",
      data: {"nationalId": "01210567022258", "productId": id, "quantity": "1"},
    );
    return response.data;
  }

  Future<dynamic> getData() async {
    var response = await dio.get(
      "https://elwekala.onrender.com/cart/get",
      data: {"nationalId": "01210567022258"},
    );
    return response.data;
  }
}
