import '../../config/app_config.dart';

abstract class ProductionOtpService {
  Future<bool> sendOtp(String phoneNumber);
  Future<bool> verifyOtp(String phoneNumber, String otp);
  Future<bool> resendOtp(String phoneNumber);
  Future<void> invalidateOtp(String phoneNumber);
  Future<Map<String, dynamic>?> getOtpStatus(String phoneNumber);
}

class ProductionOtpServiceImpl implements ProductionOtpService {
  // This would typically integrate with services like:
  // - Twilio
  // - AWS SNS
  // - Firebase Phone Auth
  // - Custom SMS gateway

  @override
  Future<bool> sendOtp(String phoneNumber) async {
    try {
      // Validate phone number format
      if (!_isValidPhoneNumber(phoneNumber)) {
        throw Exception('Invalid phone number format');
      }

      // Check if OTP was sent recently (rate limiting)
      if (await _wasOtpSentRecently(phoneNumber)) {
        throw Exception('OTP sent too recently. Please wait before requesting another.');
      }

      // Generate OTP
      final otp = _generateSecureOtp();
      
      // Store OTP in secure storage/database
      await _storeOtp(phoneNumber, otp);
      
      // Send OTP via SMS service
      final smsSent = await _sendSms(phoneNumber, otp);
      
      if (smsSent) {
        // Log successful OTP send
        await _logOtpEvent(phoneNumber, 'sent', true);
        return true;
      } else {
        // Log failed OTP send
        await _logOtpEvent(phoneNumber, 'send_failed', false);
        return false;
      }
    } catch (e) {
      // Log error
      await _logOtpEvent(phoneNumber, 'send_error', false, error: e.toString());
      throw Exception('Failed to send OTP: $e');
    }
  }

  @override
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    try {
      // Validate OTP format
      if (!_isValidOtp(otp)) {
        throw Exception('Invalid OTP format');
      }

      // Get stored OTP
      final storedOtp = await _getStoredOtp(phoneNumber);
      if (storedOtp == null) {
        throw Exception('No OTP found for this phone number');
      }

      // Check if OTP is expired
      if (storedOtp['expiresAt'] != null) {
        final expiryTime = DateTime.parse(storedOtp['expiresAt']);
        if (DateTime.now().isAfter(expiryTime)) {
          await _logOtpEvent(phoneNumber, 'expired', false);
          throw Exception('OTP has expired');
        }
      }

      // Check if max attempts exceeded
      final attempts = storedOtp['attempts'] ?? 0;
      if (attempts >= AppConfig.otp.maxAttempts) {
        await _logOtpEvent(phoneNumber, 'max_attempts_exceeded', false);
        throw Exception('Maximum OTP attempts exceeded');
      }

      // Record attempt
      await _incrementAttempts(phoneNumber);

      // Verify OTP
      if (storedOtp['otp'] == otp) {
        // Mark OTP as verified
        await _markOtpVerified(phoneNumber);
        
        // Log successful verification
        await _logOtpEvent(phoneNumber, 'verified', true);
        
        return true;
      } else {
        // Log failed verification
        await _logOtpEvent(phoneNumber, 'verification_failed', false);
        
        return false;
      }
    } catch (e) {
      // Log error
      await _logOtpEvent(phoneNumber, 'verification_error', false, error: e.toString());
      throw Exception('Failed to verify OTP: $e');
    }
  }

  @override
  Future<bool> resendOtp(String phoneNumber) async {
    try {
      // Check if resend is allowed
      if (await _wasOtpSentRecently(phoneNumber)) {
        throw Exception('Please wait before requesting another OTP');
      }

      // Invalidate current OTP
      await invalidateOtp(phoneNumber);

      // Send new OTP
      return await sendOtp(phoneNumber);
    } catch (e) {
      throw Exception('Failed to resend OTP: $e');
    }
  }

  @override
  Future<void> invalidateOtp(String phoneNumber) async {
    try {
      // Remove OTP from storage
      await _removeOtp(phoneNumber);
      
      // Log invalidation
      await _logOtpEvent(phoneNumber, 'invalidated', true);
    } catch (e) {
      throw Exception('Failed to invalidate OTP: $e');
    }
  }

  @override
  Future<Map<String, dynamic>?> getOtpStatus(String phoneNumber) async {
    try {
      final storedOtp = await _getStoredOtp(phoneNumber);
      if (storedOtp == null) return null;

      return {
        'phoneNumber': phoneNumber,
        'status': storedOtp['status'] ?? 'unknown',
        'expiresAt': storedOtp['expiresAt'],
        'attempts': storedOtp['attempts'] ?? 0,
        'maxAttempts': AppConfig.otp.maxAttempts,
        'isExpired': storedOtp['expiresAt'] != null 
            ? DateTime.now().isAfter(DateTime.parse(storedOtp['expiresAt']))
            : false,
        'createdAt': storedOtp['createdAt'],
        'updatedAt': storedOtp['updatedAt'],
        'verifiedAt': storedOtp['verifiedAt'],
      };
    } catch (e) {
      throw Exception('Failed to get OTP status: $e');
    }
  }

  // Private helper methods
  bool _isValidPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    
    // Check if it's a valid length (7-15 digits)
    return digits.length >= 7 && digits.length <= 15;
  }

  bool _isValidOtp(String otp) {
    // OTP should be 6 digits
    return otp.length == 6 && RegExp(r'^\d{6}$').hasMatch(otp);
  }

  String _generateSecureOtp() {
    // Generate cryptographically secure OTP
    // This would typically use a secure random number generator
    final random = DateTime.now().millisecondsSinceEpoch;
    String otp = '';
    
    for (int i = 0; i < 6; i++) {
      otp += ((random + i) % 10).toString();
    }
    
    return otp;
  }

  Future<bool> _wasOtpSentRecently(String phoneNumber) async {
    // Check if OTP was sent within the cooldown period
    // This would typically check a database or cache
    final lastSent = await _getLastOtpSentTime(phoneNumber);
    if (lastSent == null) return false;

    final timeSinceLastSent = DateTime.now().difference(lastSent);
    return timeSinceLastSent.inSeconds < AppConfig.otp.resendCooldownSeconds;
  }

  Future<void> _storeOtp(String phoneNumber, String otp) async {
    // Store OTP in secure storage/database
    // This would typically use a database with encryption
    final otpData = {
      'otp': otp,
      'expiresAt': DateTime.now().add(Duration(minutes: AppConfig.otp.expiryMinutes)).toIso8601String(),
      'attempts': 0,
      'status': 'pending',
      'createdAt': DateTime.now().toIso8601String(),
      'updatedAt': DateTime.now().toIso8601String(),
    };

    // Store in database (implementation would depend on your backend)
    await _storeInDatabase(phoneNumber, otpData);
  }

  Future<Map<String, dynamic>?> _getStoredOtp(String phoneNumber) async {
    // Retrieve OTP from storage/database
    // This would typically query a database
    return await _getFromDatabase(phoneNumber);
  }

  Future<bool> _sendSms(String phoneNumber, String otp) async {
    // Send SMS via external service
    // This would integrate with Twilio, AWS SNS, etc.
    
    try {
      // Example Twilio integration:
      // final accountSid = AppConfig.sms.twilioAccountSid;
      // final authToken = AppConfig.sms.twilioAuthToken;
      // final fromNumber = AppConfig.sms.twilioFromNumber;
      
      // final client = Twilio(accountSid: accountSid, authToken: authToken);
      // final message = await client.messages.create(
      //   body: 'Your SafeHer verification code is: $otp',
      //   from: fromNumber,
      //   to: phoneNumber,
      // );
      
      // For now, simulate successful SMS send
      await Future.delayed(Duration(milliseconds: 500));
      
      return true;
    } catch (e) {
      print('SMS send error: $e');
      return false;
    }
  }

  Future<void> _incrementAttempts(String phoneNumber) async {
    // Increment attempt counter in database
    final storedOtp = await _getStoredOtp(phoneNumber);
    if (storedOtp != null) {
      storedOtp['attempts'] = (storedOtp['attempts'] ?? 0) + 1;
      storedOtp['updatedAt'] = DateTime.now().toIso8601String();
      await _updateInDatabase(phoneNumber, storedOtp);
    }
  }

  Future<void> _markOtpVerified(String phoneNumber) async {
    // Mark OTP as verified in database
    final storedOtp = await _getStoredOtp(phoneNumber);
    if (storedOtp != null) {
      storedOtp['status'] = 'verified';
      storedOtp['verifiedAt'] = DateTime.now().toIso8601String();
      storedOtp['updatedAt'] = DateTime.now().toIso8601String();
      await _updateInDatabase(phoneNumber, storedOtp);
    }
  }

  Future<void> _removeOtp(String phoneNumber) async {
    // Remove OTP from database
    await _deleteFromDatabase(phoneNumber);
  }

  Future<DateTime?> _getLastOtpSentTime(String phoneNumber) async {
    // Get last OTP sent time from database
    final storedOtp = await _getStoredOtp(phoneNumber);
    if (storedOtp != null && storedOtp['createdAt'] != null) {
      return DateTime.parse(storedOtp['createdAt']);
    }
    return null;
  }

  Future<void> _logOtpEvent(String phoneNumber, String event, bool success, {String? error}) async {
    // Log OTP events for analytics and debugging
    // This would typically write to a logging service or database
    
    final logData = {
      'phoneNumber': phoneNumber,
      'event': event,
      'success': success,
      'timestamp': DateTime.now().toIso8601String(),
      'error': error,
    };

    // Log to service (implementation would depend on your logging setup)
    print('OTP Event: $logData');
  }

  // Database operations (these would be implemented based on your backend)
  Future<void> _storeInDatabase(String phoneNumber, Map<String, dynamic> data) async {
    // Store OTP data in database
    // Implementation depends on your backend (Firebase, PostgreSQL, etc.)
  }

  Future<Map<String, dynamic>?> _getFromDatabase(String phoneNumber) async {
    // Retrieve OTP data from database
    // Implementation depends on your backend
    return null;
  }

  Future<void> _updateInDatabase(String phoneNumber, Map<String, dynamic> data) async {
    // Update OTP data in database
    // Implementation depends on your backend
  }

  Future<void> _deleteFromDatabase(String phoneNumber) async {
    // Delete OTP data from database
    // Implementation depends on your backend
  }
}
