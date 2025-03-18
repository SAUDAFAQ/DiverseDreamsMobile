import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

import '../constant/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final double width;
  final bool? obscureText; // Optional parameter
  final int? maxLines;
  final bool? showPassword; // New parameter to control password visibility

  const CustomTextField(
      {super.key,
      required this.controller,
      required this.labelText,
      this.obscureText,
      this.maxLines,
      required this.width,
      this.showPassword = false}); // Default to false

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: const Color(0xFFB99FE2), // Main border color
          width: 1.0, // Border width
        ),
        boxShadow: const [
          // Shadow effect for top-left corner
          BoxShadow(
            color: Color(0xFFB99FE2),
            offset: Offset(-1, -1),
            blurRadius: 2,
            spreadRadius: 1,
          ),
        ],
      ),
      child: TextField(

        controller: widget.controller,
        maxLines: widget.maxLines ?? 1,
        obscureText: _obscureText, // Use false if null
        style: const TextStyle(color: Colors.black, fontFamily: 'PlaypenSans'),
        decoration: InputDecoration(
          hintText: widget.labelText,
          hintStyle: AppTextStyle.textStyleFourteenW300GryClr,

          labelStyle: AppTextStyle.textStyleW300PinkClr,
          filled: true,
          fillColor: Colors.white, // Background color for TextField
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none, // Disable additional borders
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          suffixIconColor: AppColors.darkBlueGrayClr,
          suffixIcon: widget.showPassword ==
                  true // Show eye icon if showPassword is true
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    // Logic to toggle password visibility
                    // This requires a stateful widget or a callback to update the state
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
