import '../constants/app_strings.dart';

class AppValidators {
  AppValidators._();

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.formRequired;
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.formRequired;
    }
    final RegExp regex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!regex.hasMatch(value.trim())) {
      return AppStrings.invalidEmail;
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.formRequired;
    }
    final RegExp regex = RegExp(r'^[0-9+\-\s]{7,15}$');
    if (!regex.hasMatch(value.trim())) {
      return AppStrings.invalidPhone;
    }
    return null;
  }

  static String? number(String? value, {bool requiredField = true}) {
    if ((value == null || value.trim().isEmpty) && requiredField) {
      return AppStrings.formRequired;
    }
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (double.tryParse(value.trim()) == null) {
      return AppStrings.invalidNumber;
    }
    return null;
  }

  static String? percentage(String? value) {
    final String? base = number(value, requiredField: true);
    if (base != null) {
      return base;
    }
    final double parsed = double.parse(value!.trim());
    if (parsed < 0 || parsed > 100) {
      return AppStrings.invalidPercent;
    }
    return null;
  }
}
