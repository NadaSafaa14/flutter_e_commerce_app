import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Core/Cache/Cache_Helper.dart';
import 'package:flutter_e_commerce_app/Providers/Auth_Provider.dart';
import 'package:flutter_e_commerce_app/Providers/Cart_Provider.dart';
import 'package:flutter_e_commerce_app/Providers/Shopping_Provider.dart';
import 'package:flutter_e_commerce_app/Screens/Login_Screen.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  CacheHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ShoppingProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider(),)
      ],
      child: MaterialApp(
        title: "E_Commerce App",
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
