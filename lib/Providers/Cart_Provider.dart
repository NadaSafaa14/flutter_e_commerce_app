import 'package:flutter/foundation.dart';
import 'package:flutter_e_commerce_app/Models/Cart_Model.dart';
import 'package:flutter_e_commerce_app/Services/Cart_Service.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  GetCartData() async {
    cartModel = await CartService.GetCart();
    notifyListeners();
  }

  AddProductToCart({required num productId, required num quantity}) async {
    await CartService.AddToCart(productId: productId, quantity: quantity);

    await GetCartData();
  }

  UpdateProductQuantity({required num id, required num quantity}) async {
    await CartService.UpdateQuantity(id: id, quantity: quantity);

    await GetCartData();
  }

  DeleteProductFromCart({required num id}) async {
    await CartService.DeleteFromCart(id: id);

    await GetCartData();
  }
}
