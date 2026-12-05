import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Providers/Auth_Provider.dart';
import 'package:flutter_e_commerce_app/Providers/Cart_Provider.dart';
import 'package:flutter_e_commerce_app/Screens/Home_Screen.dart';
import 'package:flutter_e_commerce_app/Screens/Register_Screen.dart';
import 'package:flutter_e_commerce_app/Widgets/Custom_Text_Form_Field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.account_circle_rounded,
                size: 140,
                color: Colors.blueAccent,
              ),
              SizedBox(height: 20),
              Text("Login", style: TextStyle(fontSize: 35)),
              SizedBox(height: 5),
              Text("Please login to continue", style: TextStyle(fontSize: 15)),
              SizedBox(height: 20),
              Form(
                key: formkey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: emailController,
                      icon: Icons.email_outlined,
                      label: "Email",
                      obscure: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        } else if (!value.contains("@")) {
                          return "Email must contain @";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 15),
                    CustomTextFormField(
                      controller: passwordController,
                      icon: Icons.lock_outline_rounded,
                      label: "Password",
                      obscure: !authProvider.isPasswordVisible,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password";
                        } else if (value.length < 6) {
                          return "Password must be greater than 6 characters";
                        }
                        return null;
                      },
                      suffixicon: authProvider.isPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      onsuffixpressed: () => authProvider.togglePassword(),
                    ),
                    SizedBox(height: 25),
                    SizedBox(
                      width: 140,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (formkey.currentState!.validate()) {
                            await authProvider.LoginData(
                              email: emailController.text,
                              password: passwordController.text,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  authProvider.loginModel?.message ?? "",
                                ),
                              ),
                            );

                            if (authProvider.loginModel!.status == true) {
                              await Provider.of<CartProvider>(
                                context,
                                listen: false,
                              ).GetCartData();
                              
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                            }
                          }
                        },
                        child: Text("Login", style: TextStyle(fontSize: 18)),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          elevation: 4,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterScreen(),
                          ),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account ? ",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 132, 132, 132),
                            ),
                          ),
                          Text(
                            "Register",
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
