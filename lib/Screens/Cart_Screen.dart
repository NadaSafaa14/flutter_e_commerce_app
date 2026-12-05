import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Providers/Cart_Provider.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text("My Cart"),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          if (value.cartModel == null) {
            value.GetCartData();
            return Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          }

          if (value.cartModel!.data.isEmpty) {
            return Center(
              child: Text(
                "Your Cart Is Empty",
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: value.cartModel!.data.length,
            itemBuilder: (context, index) {
              final product = value.cartModel!.data[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Card(
                  elevation: 8,
                  color: Colors.white,
                  child: ListTile(
                    title: Text(
                      product["productName"],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      product["price"].toString(),
                      style: TextStyle(color: Colors.green),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            value.UpdateProductQuantity(
                              id: product["id"],
                              quantity: product["quantity"] + 1,
                            );
                          },
                          icon: Icon(
                            Icons.add_circle_outline_rounded,
                            color: Colors.blueAccent,
                          ),
                        ),
                        Text(product["quantity"].toString()),
                        IconButton(
                          onPressed: () {
                            if (product["quantity"] > 1) {
                              value.UpdateProductQuantity(
                                id: product["id"],
                                quantity: product["quantity"] - 1,
                              );
                            }
                          },
                          icon: Icon(
                            Icons.remove_circle_outline_rounded,
                            color: Colors.red,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            value.DeleteProductFromCart(id: product["id"]);
                          },
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: const Color.fromARGB(255, 189, 51, 41),
                          ),
                        ),
                      ],
                    ),
                    leading: Image.network(
                      product["image"],
                      width: 65,
                      height: 65,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.image_not_supported_outlined);
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
