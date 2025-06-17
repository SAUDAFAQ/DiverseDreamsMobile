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
        ? screenWidth * 0.08 // 8% of screen width for narrow screens
        : screenWidth * 0.05; // 4% of screen width for larger screens

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: widget.flags.entries.map((entry) {
        final String code = entry.key;
        final String path = entry.value;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedFlag = code;
            });
            widget.onFlagSelected(code);
          },
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: screenWidth < 450 ? 4 : 8,
            ),
            padding: EdgeInsets.all(
              screenWidth < 450 ? 6 : 8,
            ),
            decoration: BoxDecoration(
              color: selectedFlag == code
                  ? const Color(0xFFD8CFF8)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                height: flagSize,
                width: flagSize,
                child: SvgPicture.asset(
                  path,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
