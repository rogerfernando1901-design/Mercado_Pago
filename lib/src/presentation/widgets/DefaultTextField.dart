import 'package:flutter/material.dart';

class DefaultTextField extends StatelessWidget {
  String label;
  String? initialValeu;
  String? errorText;
  IconData icon;
  Color? color;
  Function(String) onChanged;
  String? Function(String?)? validator;
  bool obscureText;

  DefaultTextField({
    Key? key,
    required this.label,
    required this.icon,
    required this.onChanged,
    this.errorText,
    this.validator,
    this.obscureText = false,
    this.initialValeu,
    this.color = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      initialValue: initialValeu,
      onChanged: (text) {
        onChanged(text);
      },
      validator: validator,
      decoration: InputDecoration(
        label: Text(label, style: TextStyle(color: color)),
        errorText: errorText,
        prefixIcon: Icon(icon, color: color),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: color!),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: color!),
        ),
      ),
      style: TextStyle(color: color),
    );
  }
}
