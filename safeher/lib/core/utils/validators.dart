import 'package:flutter/material.dart';

/// Utility class for input validation
class Validators {
  // Phone number validation
  static bool isValidPhoneNumber(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.isEmpty) return false;
    
    // Remove all non-digit characters
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    
    // Check if it's a valid length (7-15 digits)
    return digits.length >= 7 && digits.length <= 15;
  }
  
  static String? validatePhoneNumber(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.isEmpty) {
      return 'Phone number is required';
    }
    
    if (!isValidPhoneNumber(phoneNumber)) {
      return 'Please enter a valid phone number';
    }
    
    return null;
  }
  
  // OTP validation
  static bool isValidOtp(String? otp) {
    if (otp == null || otp.isEmpty) return false;
    
    // OTP should be exactly 6 digits
    return otp.length == 6 && RegExp(r'^\d{6}$').hasMatch(otp);
  }
  
  static String? validateOtp(String? otp) {
    if (otp == null || otp.isEmpty) {
      return 'OTP is required';
    }
    
    if (!isValidOtp(otp)) {
      return 'Please enter a valid 6-digit OTP';
    }
    
    return null;
  }
  
  // Email validation
  static bool isValidEmail(String? email) {
    if (email == null || email.isEmpty) return false;
    
    // Basic email regex pattern
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    );
    
    return emailRegex.hasMatch(email);
  }
  
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }
    
    if (!isValidEmail(email)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }
  
  // Name validation
  static bool isValidName(String? name) {
    if (name == null || name.isEmpty) return false;
    
    // Name should be at least 2 characters and contain only letters, spaces, and common punctuation
    final nameRegex = RegExp(r'^[a-zA-Z\s\-\.\']{2,50}$');
    
    return nameRegex.hasMatch(name.trim());
  }
  
  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Name is required';
    }
    
    if (!isValidName(name)) {
      return 'Please enter a valid name (2-50 characters, letters only)';
    }
    
    return null;
  }
  
  // Password validation
  static bool isValidPassword(String? password) {
    if (password == null || password.isEmpty) return false;
    
    // Password should be at least 8 characters with at least one uppercase, one lowercase, and one digit
    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d@$!%*?&]{8,}$',
    );
    
    return passwordRegex.hasMatch(password);
  }
  
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }
    
    if (password.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Password must contain at least one lowercase letter';
    }
    
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (!RegExp(r'\d').hasMatch(password)) {
      return 'Password must contain at least one digit';
    }
    
    return null;
  }
  
  // Confirm password validation
  static String? validateConfirmPassword(String? confirmPassword, String password) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (confirmPassword != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }
  
  // Required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    
    return null;
  }
  
  // Length validation
  static String? validateLength(String? value, String fieldName, int minLength, int maxLength) {
    if (value == null) return null;
    
    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters long';
    }
    
    if (value.length > maxLength) {
      return '$fieldName must be no more than $maxLength characters long';
    }
    
    return null;
  }
  
  // Number validation
  static bool isValidNumber(String? value) {
    if (value == null || value.isEmpty) return false;
    
    return double.tryParse(value) != null;
  }
  
  static String? validateNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    
    if (!isValidNumber(value)) {
      return '$fieldName must be a valid number';
    }
    
    return null;
  }
  
  // Integer validation
  static bool isValidInteger(String? value) {
    if (value == null || value.isEmpty) return false;
    
    return int.tryParse(value) != null;
  }
  
  static String? validateInteger(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    
    if (!isValidInteger(value)) {
      return '$fieldName must be a valid integer';
    }
    
    return null;
  }
  
  // URL validation
  static bool isValidUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.hasAuthority;
    } catch (e) {
      return false;
    }
  }
  
  static String? validateUrl(String? url, String fieldName) {
    if (url == null || url.isEmpty) {
      return '$fieldName is required';
    }
    
    if (!isValidUrl(url)) {
      return '$fieldName must be a valid URL';
    }
    
    return null;
  }
  
  // Date validation
  static bool isValidDate(String? date) {
    if (date == null || date.isEmpty) return false;
    
    try {
      DateTime.parse(date);
      return true;
    } catch (e) {
      return false;
    }
  }
  
  static String? validateDate(String? date, String fieldName) {
    if (date == null || date.isEmpty) {
      return '$fieldName is required';
    }
    
    if (!isValidDate(date)) {
      return '$fieldName must be a valid date';
    }
    
    return null;
  }
  
  // Time validation
  static bool isValidTime(String? time) {
    if (time == null || time.isEmpty) return false;
    
    try {
      TimeOfDay.fromDateTime(DateTime.parse('2000-01-01 $time'));
      return true;
    } catch (e) {
      return false;
    }
  }
  
  static String? validateTime(String? time, String fieldName) {
    if (time == null || time.isEmpty) {
      return '$fieldName is required';
    }
    
    if (!isValidTime(time)) {
      return '$fieldName must be a valid time (HH:MM)';
    }
    
    return null;
  }
  
  // Phone number formatting
  static String formatPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    
    if (digits.length == 10) {
      // Format as (XXX) XXX-XXXX
      return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';
    } else if (digits.length == 11 && digits.startsWith('1')) {
      // Format as +1 (XXX) XXX-XXXX
      return '+1 (${digits.substring(1, 4)}) ${digits.substring(4, 7)}-${digits.substring(7)}';
    } else if (digits.length > 11) {
      // Format as +X XXX XXX XXXX
      return '+${digits.substring(0, digits.length - 10)} ${digits.substring(digits.length - 10, digits.length - 7)} ${digits.substring(digits.length - 7, digits.length - 4)} ${digits.substring(digits.length - 4)}';
    }
    
    return phoneNumber;
  }
  
  // OTP formatting
  static String formatOtp(String otp) {
    // Add spaces every 2 digits for better readability
    final digits = otp.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.length <= 2) return digits;
    
    final formatted = <String>[];
    for (int i = 0; i < digits.length; i += 2) {
      if (i + 2 <= digits.length) {
        formatted.add(digits.substring(i, i + 2));
      } else {
        formatted.add(digits.substring(i));
      }
    }
    
    return formatted.join(' ');
  }
  
  // Credit card number validation
  static bool isValidCreditCard(String? cardNumber) {
    if (cardNumber == null || cardNumber.isEmpty) return false;
    
    // Remove spaces and dashes
    final digits = cardNumber.replaceAll(RegExp(r'[\s\-]'), '');
    
    // Check if it's all digits and has valid length
    if (!RegExp(r'^\d{13,19}$').hasMatch(digits)) {
      return false;
    }
    
    // Luhn algorithm validation
    int sum = 0;
    bool alternate = false;
    
    for (int i = digits.length - 1; i >= 0; i--) {
      int n = int.parse(digits[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n = (n % 10) + 1;
        }
      }
      sum += n;
      alternate = !alternate;
    }
    
    return sum % 10 == 0;
  }
  
  // Social Security Number validation (US)
  static bool isValidSSN(String? ssn) {
    if (ssn == null || ssn.isEmpty) return false;
    
    // Remove dashes and spaces
    final digits = ssn.replaceAll(RegExp(r'[\s\-]'), '');
    
    // Check if it's exactly 9 digits
    if (!RegExp(r'^\d{9}$').hasMatch(digits)) {
      return false;
    }
    
    // Check for invalid patterns
    if (digits == '000000000' ||
        digits == '111111111' ||
        digits == '222222222' ||
        digits == '333333333' ||
        digits == '444444444' ||
        digits == '555555555' ||
        digits == '666666666' ||
        digits == '777777777' ||
        digits == '888888888' ||
        digits == '999999999') {
      return false;
    }
    
    return true;
  }
  
  // ZIP code validation (US)
  static bool isValidZipCode(String? zipCode) {
    if (zipCode == null || zipCode.isEmpty) return false;
    
    // Remove spaces
    final clean = zipCode.replaceAll(' ', '');
    
    // Check for 5-digit or 9-digit format (ZIP+4)
    return RegExp(r'^\d{5}(-\d{4})?$').hasMatch(clean);
  }
  
  // Age validation
  static bool isValidAge(int age) {
    return age >= 0 && age <= 150;
  }
  
  static String? validateAge(int? age, String fieldName) {
    if (age == null) {
      return '$fieldName is required';
    }
    
    if (!isValidAge(age)) {
      return '$fieldName must be between 0 and 150';
    }
    
    return null;
  }
  
  // Rating validation
  static bool isValidRating(double rating) {
    return rating >= 0.0 && rating <= 5.0;
  }
  
  static String? validateRating(double? rating, String fieldName) {
    if (rating == null) {
      return '$fieldName is required';
    }
    
    if (!isValidRating(rating)) {
      return '$fieldName must be between 0.0 and 5.0';
    }
    
    return null;
  }
  
  // Percentage validation
  static bool isValidPercentage(double percentage) {
    return percentage >= 0.0 && percentage <= 100.0;
  }
  
  static String? validatePercentage(double? percentage, String fieldName) {
    if (percentage == null) {
      return '$fieldName is required';
    }
    
    if (!isValidPercentage(percentage)) {
      return '$fieldName must be between 0.0% and 100.0%';
    }
    
    return null;
  }
  
  // Custom validation with callback
  static String? validateWithCallback<T>(
    T? value,
    String fieldName,
    String? Function(T?) validator,
  ) {
    return validator(value);
  }
  
  // Multiple validators
  static String? validateMultiple(
    String? value,
    List<String? Function(String?)> validators,
  ) {
    for (final validator in validators) {
      final error = validator(value);
      if (error != null) {
        return error;
      }
    }
    return null;
  }
}
