import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_e_commerce_app/Providers/Cart_Provider.dart';
import 'package:flutter_e_commerce_app/Providers/Shopping_Provider.dart';
import 'package:flutter_e_commerce_app/Screens/Cart_Screen.dart';
import 'package:flutter_e_commerce_app/Screens/Details_Screen.dart';
import 'package:flutter_e_commerce_app/Screens/Search_Screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Shopping"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchScreen()),
            );
          },
          icon: Icon(Icons.search_rounded),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart_outlined),
          ),
          SizedBox(width: 4),
        ],
      ),

      body: Consumer<ShoppingProvider>(
        builder: (context, value, child) {
          if (value.shoppingModel == null) {
            value.GetProductsData();
            return Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: value.shoppingModel!.data.length,
              itemBuilder: (context, index) {
                final product = value.shoppingModel!.data[index];
                final cartProvider = Provider.of<CartProvider>(context);
                final isAdded =
                    cartProvider.cartModel?.data.any(
                      (x) => x["productId"] == product["id"],
                    ) ??
                    false;

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsScreen(product: product),
                      ),
                    );
                  },
                  child: Card(
                    color: Colors.white,
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              product["image"],
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.image_not_supported_outlined);
                              },
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            product["name"],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 2),
                          Text(
                            "${product["price"]}\$",
                            style: TextStyle(color: Colors.green),
                          ),
                          SizedBox(height: 4),
                          SizedBox(
                            height: 30,
                            width: 130,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isAdded
                                    ? const Color.fromARGB(255, 123, 123, 123)
                                    : Colors.blueAccent,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                !isAdded
                                    ? Provider.of<CartProvider>(
                                        context,
                                        listen: false,
                                      ).AddProductToCart(
                                        productId: product["id"],
                                        quantity: 1,
                                      )
                                    : () {};
                              },
                              child: Text(isAdded ? "Added" : "Add to Cart"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
