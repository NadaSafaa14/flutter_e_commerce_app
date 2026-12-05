import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_e_commerce_app/Providers/Cart_Provider.dart';
import 'package:flutter_e_commerce_app/Providers/Shopping_Provider.dart';
import 'package:flutter_e_commerce_app/Screens/Details_Screen.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Text("Search Screen"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              Provider.of<ShoppingProvider>(
                context,
                listen: false,
              ).SearchProductsData(query: value);
            },
          ),
          Expanded(
            child: Consumer<ShoppingProvider>(
              builder: (context, value, child) {
                if (value.filteredProducts.isEmpty) {
                  return Center(child: Text("Type a keyword to search"));
                }
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: value.filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = value.filteredProducts[index];
                      final cartProvider = Provider.of<CartProvider>(context);
                      cartProvider.GetCartData();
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
                              builder: (context) =>
                                  DetailsScreen(product: product),
                            ),
                          );
                        },
                        child: CustomProductCard(
                          product: product,
                          isAdded: isAdded,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CustomProductCard extends StatelessWidget {
  const new({super.key, required this.product, required this.isAdded});

  final dynamic product;
  final bool isAdded;

  @override
  Widget build(BuildContext context) {
    return Card(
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
            Text(product["name"], maxLines: 1, overflow: TextOverflow.ellipsis),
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
    );
  }
}
