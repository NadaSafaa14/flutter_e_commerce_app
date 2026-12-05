import 'package:flutter/foundation.dart';
import 'package:flutter_e_commerce_app/Models/Shopping_Model.dart';
import 'package:flutter_e_commerce_app/Services/Shopping_Service.dart';

class ShoppingProvider extends ChangeNotifier {
  ShoppingModel? shoppingModel;

  GetProductsData() async {
    shoppingModel = await ShoppingService.GetProducts();
    notifyListeners();
  }
}
