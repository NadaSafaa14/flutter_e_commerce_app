import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Providers/Auth_Provider.dart';
import 'package:flutter_e_commerce_app/Screens/Home_Screen.dart';
import 'package:flutter_e_commerce_app/Screens/Login_Screen.dart';
import 'package:flutter_e_commerce_app/Widgets/Custom_Text_Form_Field.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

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
              Text("Register", style: TextStyle(fontSize: 35)),
              SizedBox(height: 5),
              Text("Please Register to login", style: TextStyle(fontSize: 15)),
              SizedBox(height: 20),
              Form(
                key: formkey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: nameController,
                      icon: Icons.person_outline_rounded,
                      label: "Name",
                      obscure: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your name";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 15),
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
                      controller: phoneController,
                      icon: Icons.phone_outlined,
                      label: "Phone",
                      obscure: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your phone";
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
                            await authProvider.RegisterData(
                              email: emailController.text,
                              password: passwordController.text,
                              name: nameController.text,
                              phone: phoneController.text,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  authProvider.registerModel?.message ?? "",
                                ),
                              ),
                            );

                            if (authProvider.registerModel!.status == true) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            }
                          }
                        },
                        child: Text("Register", style: TextStyle(fontSize: 18)),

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
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account ? ",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 132, 132, 132),
                            ),
                          ),
                          Text(
                            "Login",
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
