import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  String label;
  String? Function(String?) validator;
  bool obscure;
  IconData icon;
  IconData? suffixicon;
  void Function()? onsuffixpressed;

  CustomTextFormField({
    super.key,
    required this.controller,
    required this.icon,
    required this.label,
    required this.obscure,
    this.onsuffixpressed,
    this.suffixicon,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      cursorColor: Colors.blueAccent,
      decoration: InputDecoration(
        floatingLabelStyle: TextStyle(color: Colors.blueAccent),

        prefixIcon: Icon(icon, color: Colors.grey),
        label: Text(label),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),
        suffixIcon: IconButton(
          onPressed: onsuffixpressed,
          icon: Icon(suffixicon, color: Colors.grey),
        ),
      ),
    );
  }
}
