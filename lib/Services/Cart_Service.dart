import 'package:dio/dio.dart';
import 'package:flutter_e_commerce_app/Core/Cache/Cache_Helper.dart';
import 'package:flutter_e_commerce_app/Core/Network/API_Constants.dart';
import 'package:flutter_e_commerce_app/Models/Cart_Model.dart';

class CartService {
  static Dio dio = Dio();

  static GetOptions() {
    var token = CacheHelper.getData(key: "token");

    return Options(headers: {"Authorization": "Bearer $token"});
  }

  static GetCart() async {
    try {
      Response response = await dio.get(
        "${ApiConstants.baseURL}/Cart",
        options: GetOptions(),
      );

      return CartModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  // static GetCart() async {
  //   try {
  //     Response response = await dio.get(
  //       "${ApiConstants.baseURL}/Cart",
  //       options: GetOptions(),
  //     );

  //     print("STATUS: ${response.statusCode}");
  //     print("DATA: ${response.data}");

  //     return CartModel.FromJSON(response.data);
  //   } on DioException catch (e) {
  //     print("ERROR TYPE: ${e.type}");
  //     print("ERROR MESSAGE: ${e.message}");
  //     print("ERROR RESPONSE: ${e.response?.data}");
  //     rethrow;
  //   }
  // }

  static AddToCart({required num productId, required num quantity}) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseURL}/Cart",
        options: GetOptions(),
        data: {"productId": productId, "quantity": quantity},
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static UpdateQuantity({required num id, required num quantity}) async {
    try {
      Response response = await dio.put(
        "${ApiConstants.baseURL}/Cart/$id",
        options: GetOptions(),
        data: {"quantity": quantity},
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static DeleteFromCart({required num id}) async {
    try {
      Response response = await dio.delete(
        "${ApiConstants.baseURL}/Cart/$id",
        options: GetOptions(),
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
