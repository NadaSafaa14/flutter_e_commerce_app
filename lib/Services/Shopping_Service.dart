import 'package:dio/dio.dart';
import 'package:flutter_e_commerce_app/Core/Network/API_Constants.dart';
import 'package:flutter_e_commerce_app/Models/Shopping_Model.dart';

class ShoppingService {
  static Dio dio = Dio();

  static GetProducts() async {
    try {
      Response response = await dio.get("${ApiConstants.baseURL}/products");

      return ShoppingModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
