import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class FluidPressButton extends StatefulWidget {
  const FluidPressButton({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.topColor,
    required this.bottomColor,
    this.defaultTopInset,
    this.defaultBottomInset,
    this.borderColor,
    this.borderWidth,
    this.onPressed,
    this.child,
  });

  final double width;
  final double height;
  final double borderRadius;
  final Color topColor;
  final Color bottomColor;
  final double? defaultTopInset;
  final double? defaultBottomInset;
  final Color? borderColor;
  final double? borderWidth;
  final Future Function()? onPressed;
  final Widget Function()? child;

  @override
  State<FluidPressButton> createState() => _FluidPressButtonState();
}

class _FluidPressButtonState extends State<FluidPressButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  bool _isAnimating = false;
  bool _isCallbackExecuting = false;
  late AnimationController _animationController;
  late Animation<double> _topInsetAnimation;
  late Animation<double> _bottomInsetAnimation;
  late Animation<double> _shadowOffsetAnimation;
  late Animation<double> _colorDarkenAnimation;
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _topInsetAnimation = Tween<double>(
      begin: widget.defaultTopInset ?? 1.0,
      end: (widget.defaultTopInset ?? 1.0) - 1.0,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _bottomInsetAnimation = Tween<double>(
      begin: widget.defaultBottomInset ?? 1.5,
      end: (widget.defaultBottomInset ?? 1.5) - 1.5,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _shadowOffsetAnimation = Tween<double>(begin: 5.0, end: 3.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _colorDarkenAnimation = Tween<double>(begin: 0.0, end: 0.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) async {
    _playButtonPressSound();

    setState(() {
      _isPressed = true;
    });
    await _completeFullAnimation();
  }

  void _handleTapUp(TapUpDetails details) async {
    if (_isCallbackExecuting) return;

    setState(() {
      _isPressed = false;
    });

    if (_animationController.isCompleted) {
      _animationController.reverse();
    }

    if (widget.onPressed != null) {
      setState(() {
        _isCallbackExecuting = true;
      });
      try {
        await widget.onPressed!();
      } finally {
        if (mounted) {
          setState(() {
            _isCallbackExecuting = false;
          });
        }
      }
    }
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
  }

  Future<void> _completeFullAnimation() async {
    _isAnimating = true;

    await _animationController.forward();

    if (!_isPressed) {
      await Future.delayed(Duration(milliseconds: 200));
      if (!mounted) return;
      await _animationController.reverse();
    }

    _isAnimating = false;
  }

  Color _darkenColor(Color color, double factor) {
    return Color.fromRGBO(
      (color.red * (1 - factor)).round(),
      (color.green * (1 - factor)).round(),
      (color.blue * (1 - factor)).round(),
      1.0,
    );
  }

  Future<void> _playButtonPressSound() async {
    try {
      await _audioPlayer.play(AssetSource('audio/ButtonPress.mp3'));
    } catch (e) {
      // Silently handle audio errors to not interrupt button functionality
      debugPrint('Button press sound error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        final topInset = _topInsetAnimation.value;
        final bottomInset = _bottomInsetAnimation.value;

        final Color animatedTopColor = _darkenColor(
          widget.topColor,
          _colorDarkenAnimation.value,
        );

        final Color animatedBottomColor = _darkenColor(
          widget.bottomColor,
          _colorDarkenAnimation.value,
        );

        final highlightBoost = _isPressed ? 30 : 100;
        final shadowDecrease = _isPressed ? 10 : 20;

        final highlightColor = Color.fromRGBO(
          animatedTopColor.red + highlightBoost > 255
              ? 255
              : animatedTopColor.red + highlightBoost,
          animatedTopColor.green + highlightBoost > 255
              ? 255
              : animatedTopColor.green + highlightBoost,
          animatedTopColor.blue + highlightBoost > 255
              ? 255
              : animatedTopColor.blue + highlightBoost,
          1.0,
        );

        final shadowColor = Color.fromRGBO(
          animatedBottomColor.red - shadowDecrease < 0
              ? 0
              : animatedBottomColor.red - shadowDecrease,
          animatedBottomColor.green - shadowDecrease < 0
              ? 0
              : animatedBottomColor.green - shadowDecrease,
          animatedBottomColor.blue - shadowDecrease < 0
              ? 0
              : animatedBottomColor.blue - shadowDecrease,
          1.0,
        );

        return GestureDetector(
          onTapDown: widget.onPressed != null ? _handleTapDown : null,
          onTapUp: widget.onPressed != null ? _handleTapUp : null,
          onTapCancel: widget.onPressed != null ? _handleTapCancel : null,
          child: Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              boxShadow: [
                BoxShadow(
                  color: shadowColor.withOpacity(0.25),
                  offset: Offset(0, _shadowOffsetAnimation.value),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: widget.height / 2,
                    child: Container(
                      decoration: BoxDecoration(
                        color: highlightColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(widget.borderRadius),
                          topRight: Radius.circular(widget.borderRadius),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: widget.height / 2,
                    child: Container(
                      decoration: BoxDecoration(
                        color: shadowColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(widget.borderRadius),
                          bottomRight: Radius.circular(widget.borderRadius),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: topInset,
                    left: 0,
                    right: 0,
                    bottom: bottomInset,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [animatedTopColor, animatedBottomColor],
                        ),
                        borderRadius: BorderRadius.circular(
                          widget.borderRadius -
                              math.max(topInset, bottomInset) / 1.8,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 11,
                    left: 11,
                    child: Transform(
                      transform:
                          Matrix4.identity()
                            ..rotateZ(-30 * math.pi / 180)
                            ..scale(1.0, 0.6),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: highlightColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  if (widget.borderColor != null && widget.borderWidth != null)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            widget.borderRadius,
                          ),
                          border: Border.all(
                            color: widget.borderColor!,
                            width: widget.borderWidth!,
                          ),
                        ),
                      ),
                    ),
                  if (widget.child != null)
                    Positioned.fill(child: widget.child!.call()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
