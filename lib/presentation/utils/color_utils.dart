import 'dart:ui';

Color hexToColor(String hex) {
  hex = hex.replaceAll('#', '');
  if (hex.length == 6) {
    hex = 'FF' + hex; // Add full opacity by default
  }
  return Color(int.parse('0x$hex'));
}
