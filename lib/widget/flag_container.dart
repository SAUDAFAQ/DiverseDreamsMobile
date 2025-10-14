import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectableFlags extends StatefulWidget {
  final Map<String, String> flags; // Key: Language Code, Value: SVG Path
  final String initialSelectedFlag;
  final Function(String) onFlagSelected;

  const SelectableFlags({
    super.key,
    required this.flags,
    required this.initialSelectedFlag,
    required this.onFlagSelected,
  });

  @override
  State<SelectableFlags> createState() => _SelectableFlagsState();
}

class _SelectableFlagsState extends State<SelectableFlags> {
  late String selectedFlag;

  @override
  void initState() {
    super.initState();
    selectedFlag = widget.initialSelectedFlag;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double flagSize = screenWidth <= 500
        ? screenWidth * 0.08
        : screenWidth * 0.05;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: widget.flags.entries.map((entry) {
        final String code = entry.key;
        final String path = entry.value;
        final isSelected = selectedFlag == code;

        return _AnimatedFlag(
          code: code,
          path: path,
          isSelected: isSelected,
          flagSize: flagSize,
          screenWidth: screenWidth,
          onTap: () {
            setState(() {
              selectedFlag = code;
            });
            widget.onFlagSelected(code);
          },
        );
      }).toList(),
    );
  }
}

class _AnimatedFlag extends StatefulWidget {
  final String code;
  final String path;
  final bool isSelected;
  final double flagSize;
  final double screenWidth;
  final VoidCallback onTap;

  const _AnimatedFlag({
    required this.code,
    required this.path,
    required this.isSelected,
    required this.flagSize,
    required this.screenWidth,
    required this.onTap,
  });

  @override
  State<_AnimatedFlag> createState() => _AnimatedFlagState();
}

class _AnimatedFlagState extends State<_AnimatedFlag> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.5,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    if (widget.isSelected) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(_AnimatedFlag oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      if (widget.isSelected) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return GestureDetector(
          onTap: widget.onTap,
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: widget.screenWidth < 450 ? 4 : 8,
            ),
            padding: EdgeInsets.all(
              widget.screenWidth < 450 ? 6 : 8,
            ),
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  height: widget.flagSize,
                  width: widget.flagSize,
                  child: SvgPicture.asset(
                    widget.path,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
