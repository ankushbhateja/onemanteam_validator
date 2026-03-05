import 'package:flutter/material.dart';
class OMTValidator {
  // Combine multiple validators — returns first error found
  static FormFieldValidator<String> compose(
      List<FormFieldValidator<String>> validators,
      ) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }

  static String? required(String? value,
      {String message = "This field is required"}) {
    return (value == null || value.trim().isEmpty) ? message : null;
  }

  static String? email(String? value,
      {String message = "Invalid email address"}) {
    if (value == null || value.isEmpty) return message;
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,}$');
    return emailRegex.hasMatch(value) ? null : message;
  }

  static String? phoneNumberIN(String? value,
      {String message = "Invalid phone number"}) {
    if (value == null || value.isEmpty) return message;
    final cleaned = value.replaceAll(RegExp(r'[\s\-]'), '');
    final phoneRegex = RegExp(r'^[6-9]\d{9}$');
    return phoneRegex.hasMatch(cleaned) ? null : message;
  }

  static String? isInt(String? value,
      {String message = "Must be a whole number"}) {
    if (value == null || value.isEmpty) return message;
    return int.tryParse(value) != null ? null : message;
  }

  static String? isDouble(String? value,
      {String message = "Must be a number"}) {
    if (value == null || value.isEmpty) return message;
    return double.tryParse(value) != null ? null : message;
  }

  static String? minLength(String? value, int min,
      {String? message}) {
    if (value == null || value.length < min) {
      return message ?? "Must be at least $min characters";
    }
    return null;
  }

  static String? maxLength(String? value, int max,
      {String? message}) {
    if (value != null && value.length > max) {
      return message ?? "Must be at most $max characters";
    }
    return null;
  }

  static String? minValue(String? value, num min,
      {String? message}) {
    final parsed = num.tryParse(value ?? '');
    if (parsed == null || parsed < min) {
      return message ?? "Must be at least $min";
    }
    return null;
  }

  static String? maxValue(String? value, num max,
      {String? message}) {
    final parsed = num.tryParse(value ?? '');
    if (parsed == null || parsed > max) {
      return message ?? "Must be at most $max";
    }
    return null;
  }


  static String? strongPassword(
      String? value, {
        int minLength = 8,
        String? message,
      }) {
    if (value == null || value.isEmpty) {
      return message ?? "Password is required";
    }

    if (value.length < minLength) {
      return message ?? "Password must be at least $minLength characters";
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return message ?? "Password must contain at least one uppercase letter";
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return message ?? "Password must contain at least one lowercase letter";
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return message ?? "Password must contain at least one number";
    }
    if (!value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
      return message ?? "Password must contain at least one special character";
    }

    return null;
  }
}