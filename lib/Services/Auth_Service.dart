import 'package:dio/dio.dart';
import 'package:flutter_e_commerce_app/Core/Cache/Cache_Helper.dart';
import 'package:flutter_e_commerce_app/Core/Network/API_Constants.dart';
import 'package:flutter_e_commerce_app/Models/Auth_Model.dart';

class AuthService {
  static Dio dio = Dio();

  static Register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseURL}/auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );
      return AuthModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Login({required String email, required String password}) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseURL}/auth/login",
        data: {"email": email, "password": password},
      );

      AuthModel authModel = AuthModel.FromJSON(response.data);

      if (authModel.status == true) {
        String? token = response.data["data"]?["token"];

        if (token != null) {
          CacheHelper.setData(key: "token", value: token);
        }
      }
      return authModel;
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
