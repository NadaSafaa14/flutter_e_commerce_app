import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Models/Auth_Model.dart';
import 'package:flutter_e_commerce_app/Services/Auth_Service.dart';

class AuthProvider extends ChangeNotifier {

  bool isPasswordVisible = false;

  togglePassword()
  {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  AuthModel? registerModel;
  AuthModel? loginModel;

  RegisterData({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    registerModel = await AuthService.Register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    notifyListeners();
  }

  LoginData({required String email, required String password}) async {
    loginModel = await AuthService.Login(email: email, password: password);
    notifyListeners();
  }
}
