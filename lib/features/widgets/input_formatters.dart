import 'package:flutter/services.dart';

class ZoomIDTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Remove any existing spaces
    String cleaned = text.replaceAll(RegExp(r'\s+'), '');

    if (cleaned.length <= 3) {
      return newValue;
    } else if (cleaned.length <= 6) {
      cleaned = cleaned.replaceRange(3, 3, ' ');
    } else if (cleaned.length <= 9) {
      cleaned = cleaned.replaceRange(3, 3, ' ').replaceRange(7, 7, ' ');
    } else if (cleaned.length <= 11) {
      cleaned = cleaned
          .replaceRange(3, 3, ' ')
          .replaceRange(7, 7, ' ')
          .replaceRange(12, 12, ' ');
    }

    return TextEditingValue(
      text: cleaned,
      selection: TextSelection.collapsed(offset: cleaned.length),
    );
  }
}

class USPhoneNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Remove any existing spaces
    String cleaned = text.replaceAll(RegExp(r'\D'), '');

    if (cleaned.length <= 3) {
      return newValue;
    } else if (cleaned.length <= 6) {
      cleaned = cleaned.replaceRange(3, 3, ' ');
    } else if (cleaned.length <= 9) {
      cleaned = cleaned.replaceRange(3, 3, ' ').replaceRange(7, 7, ' ');
    } else if (cleaned.length <= 11) {
      cleaned = cleaned
          .replaceRange(3, 3, ' ')
          .replaceRange(7, 7, ' ')
          .replaceRange(12, 12, '');
    }

    return TextEditingValue(
      text: cleaned,
      selection: TextSelection.collapsed(offset: cleaned.length),
    );
  }
}

class USPhoneNumberTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Remove any existing non-digit characters
    String cleaned = text.replaceAll(RegExp(r'\D'), '');

    if (cleaned.length <= 3) {
      return TextEditingValue(
        text: '($cleaned',
        selection: TextSelection.collapsed(offset: cleaned.length + 1),
      );
    } else if (cleaned.length <= 6) {
      final firstPart = cleaned.substring(0, 3);
      final secondPart = cleaned.substring(3, cleaned.length);
      return TextEditingValue(
        text: '($firstPart) $secondPart',
        selection: TextSelection.collapsed(offset: cleaned.length + 3),
      );
    } else if (cleaned.length <= 10) {
      final firstPart = cleaned.substring(0, 3);
      final secondPart = cleaned.substring(3, 6);
      final thirdPart = cleaned.substring(6, cleaned.length);
      return TextEditingValue(
        text: '($firstPart) $secondPart-$thirdPart',
        selection: TextSelection.collapsed(offset: cleaned.length + 4),
      );
    }

    return TextEditingValue(
      text: cleaned,
      selection: TextSelection.collapsed(offset: cleaned.length),
    );
  }
}
