import 'package:flutter/services.dart';

// For Title and Description
class NoSpaceBeginAndEnd extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldText,
    TextEditingValue newText,
  ) {
    if (newText.text.startsWith(' ')) {
      final trim = newText.text.replaceFirst(RegExp(r'^\s+'), '');
      return TextEditingValue(
        text: trim,
        selection: TextSelection.collapsed(offset: trim.length),
      );
    }
    return newText;
  }
}
