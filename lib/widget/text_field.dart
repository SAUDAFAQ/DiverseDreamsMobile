import 'package:flutter/material.dart';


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

class _CustomTextFieldState extends State<CustomTextField> 
    with SingleTickerProviderStateMixin {
  bool _obscureText = false;
  bool _isFocused = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText ?? false;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: widget.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              gradient: _isFocused
                  ? LinearGradient(
                      colors: [
                        Colors.white,
                        const Color(0xFFB99FE2).withOpacity(0.02),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: _isFocused ? null : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: _isFocused
                      ? const Color(0xFFB99FE2).withOpacity(0.3)
                      : const Color(0xFFB99FE2).withOpacity(0.12),
                  offset: _isFocused ? const Offset(0, 8) : const Offset(0, 4),
                  blurRadius: _isFocused ? 24 : 16,
                  spreadRadius: _isFocused ? 0 : -2,
                ),
                BoxShadow(
                  color: _isFocused
                      ? const Color(0xFFB99FE2).withOpacity(0.15)
                      : const Color(0xFF000000).withOpacity(0.04),
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Focus(
              onFocusChange: (hasFocus) {
                setState(() {
                  _isFocused = hasFocus;
                  if (hasFocus) {
                    _animationController.forward();
                  } else {
                    _animationController.reverse();
                  }
                });
              },
              child: TextField(
                controller: widget.controller,
                maxLines: widget.maxLines ?? 1,
                obscureText: _obscureText,
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontFamily: 'PlaypenSans',
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
                decoration: InputDecoration(
                  hintText: widget.labelText,
                  hintStyle: TextStyle(
                    color: const Color(0xFF94A3B8),
                    fontFamily: 'PlaypenSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.1,
                  ),
                  filled: true,
                  fillColor: Colors.transparent,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: const Color(0xFFE2E8F0).withOpacity(0.6),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: const BorderSide(
                      color: Color(0xFFB99FE2),
                      width: 2.5,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: const BorderSide(
                      color: Color(0xFFEF4444),
                      width: 1.5,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: const BorderSide(
                      color: Color(0xFFEF4444),
                      width: 2.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 18,
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  suffixIcon: widget.showPassword == true
                      ? Container(
                          margin: const EdgeInsets.only(right: 4),
                          child: IconButton(
                            icon: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              transitionBuilder: (child, animation) {
                                return RotationTransition(
                                  turns: animation,
                                  child: FadeTransition(
                                    opacity: animation,
                                    child: child,
                                  ),
                                );
                              },
                              child: Icon(
                                _obscureText
                                    ? Icons.visibility_off_rounded
                                    : Icons.visibility_rounded,
                                key: ValueKey(_obscureText),
                                color: _isFocused
                                    ? const Color(0xFFB99FE2)
                                    : const Color(0xFF64748B),
                                size: 22,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            splashRadius: 22,
                            padding: const EdgeInsets.all(8),
                            constraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: 40,
                            ),
                            tooltip: _obscureText 
                                ? 'Show password' 
                                : 'Hide password',
                          ),
                        )
                      : null,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
