import 'package:flutter/foundation.dart';
import 'package:flutter_e_commerce_app/Models/Shopping_Model.dart';
import 'package:flutter_e_commerce_app/Services/Shopping_Service.dart';

class ShoppingProvider extends ChangeNotifier {
  ShoppingModel? shoppingModel;

  GetProductsData() async {
    shoppingModel = await ShoppingService.GetProducts();
    notifyListeners();
  }

  List<dynamic> filteredProducts = [];

  SearchProductsData({String? query}) {
    if (query!.isEmpty) {
      filteredProducts = [];
      notifyListeners();
    } else {
      filteredProducts = shoppingModel!.data.where((x) {
        return x["name"].toString().trim().toLowerCase().contains(
          query.trim().toLowerCase(),
        );
      }).toList();
    }
    notifyListeners();
  }
}
