import 'package:diverse_dream/constant/app_strings.dart';
import 'package:flutter/material.dart';

class CustomDropdown extends StatelessWidget {
  final List<String> options; // List of strings for the dropdown options
  final String? value; // Currently selected value
  final ValueChanged<String?> onChanged; // Callback to handle selection updates
  final int? preSelectedIndex; // Add this new field

  const CustomDropdown({
    super.key,
    required this.options,
    this.value,
    required this.onChanged,
    this.preSelectedIndex, // Add this to constructor
  });

  @override
  Widget build(BuildContext context) {
    // Use value directly if provided, otherwise use preSelectedIndex
    final currentValue = value ??
        (preSelectedIndex != null && preSelectedIndex! < options.length
            ? options[preSelectedIndex!]
            : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFB99FE2), width: 1),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFB99FE2).withOpacity(0.3),
                offset: const Offset(0, 4),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentValue, // Changed from initialValue to currentValue
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: Color(0xFF424376)),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: Color(0xFF424376),
              ),
              hint:  Text(
                AppStrings.selectAnOption,
                style: TextStyle(color: Color(0xFFB99FE2)),
              ),
              items: options.map((option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(
                    option,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF424376),
                      fontFamily: 'PlaypenSans',
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
