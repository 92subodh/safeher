import '../../config/otp_test_config.dart';

abstract class OtpService {
  Future<bool> sendOtp(String phoneNumber);
  Future<bool> verifyOtp(String phoneNumber, String otp);
  Future<bool> resendOtp(String phoneNumber);
  Future<void> invalidateOtp(String phoneNumber);
  Future<Map<String, dynamic>?> getOtpStatus(String phoneNumber);
}

// Factory class to create appropriate OTP service
class OtpServiceFactory {
  static OtpService create() {
    // Check configuration to determine which service to use
    if (OtpTestConfig.isMockOtpEnabled) {
      return MockOtpService();
    } else {
      return ProductionOtpService();
    }
  }

  static OtpService createMock() {
    return MockOtpService();
  }

  static OtpService createProduction() {
    return ProductionOtpService();
  }
}

// Mock OTP service for testing and development
class MockOtpService implements OtpService {
  final Map<String, MockOtpData> _otpData = {};
  final Map<String, DateTime> _lastOtpSent = {};

  @override
  Future<bool> sendOtp(String phoneNumber) async {
    try {
      // Check if OTP was sent recently
      if (_wasOtpSentRecently(phoneNumber)) {
        return false;
      }

      // Generate mock OTP
      final otp = _generateMockOtp();
      
      // Create mock OTP data
      final mockData = MockOtpData(
        phoneNumber: phoneNumber,
        otp: otp,
        expiresAt: DateTime.now().add(Duration(minutes: OtpTestConfig.otpExpiryMinutes)),
        maxAttempts: OtpTestConfig.maxOtpAttempts,
        attempts: [],
        status: OtpStatus.pending,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        metadata: {
          'service': 'mock',
          'testMode': true,
        },
      );

      // Store mock data
      _otpData[phoneNumber] = mockData;
      _lastOtpSent[phoneNumber] = DateTime.now();

      // Simulate network delay
      await Future.delayed(Duration(milliseconds: OtpTestConfig.mockDelayMs));

      // Log for debugging
      if (OtpTestConfig.showDebugInfo) {
        print('Mock OTP sent to $phoneNumber: $otp');
      }

      return true;
    } catch (e) {
      print('Error sending mock OTP: $e');
      return false;
    }
  }

  @override
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    try {
      final mockData = _otpData[phoneNumber];
      if (mockData == null) {
        return false;
      }

      // Check if OTP is expired
      if (mockData.isExpired) {
        return false;
      }

      // Check if max attempts exceeded
      if (mockData.attempts.length >= mockData.maxAttempts) {
        return false;
      }

      // Record attempt
      final attempt = OtpAttempt(
        otp: otp,
        timestamp: DateTime.now(),
        ipAddress: 'mock_ip',
        userAgent: 'mock_user_agent',
        success: false,
      );

      mockData.attempts.add(attempt);

      // Verify OTP
      if (mockData.otp == otp) {
        attempt.success = true;
        mockData.status = OtpStatus.verified;
        mockData.verifiedAt = DateTime.now();
        mockData.updatedAt = DateTime.now();
        
        // Update statistics
        _updateStatistics(mockData);
        
        return true;
      } else {
        // Update statistics for failed attempt
        _updateStatistics(mockData);
        return false;
      }
    } catch (e) {
      print('Error verifying mock OTP: $e');
      return false;
    }
  }

  @override
  Future<bool> resendOtp(String phoneNumber) async {
    try {
      // Check if resend is allowed
      if (_wasOtpSentRecently(phoneNumber)) {
        return false;
      }

      // Invalidate current OTP
      await invalidateOtp(phoneNumber);

      // Send new OTP
      return await sendOtp(phoneNumber);
    } catch (e) {
      print('Error resending mock OTP: $e');
      return false;
    }
  }

  @override
  Future<void> invalidateOtp(String phoneNumber) async {
    _otpData.remove(phoneNumber);
    _lastOtpSent.remove(phoneNumber);
  }

  @override
  Future<Map<String, dynamic>?> getOtpStatus(String phoneNumber) async {
    final mockData = _otpData[phoneNumber];
    if (mockData == null) return null;

    return {
      'phoneNumber': mockData.phoneNumber,
      'status': mockData.status.toString(),
      'expiresAt': mockData.expiresAt?.toIso8601String(),
      'attempts': mockData.attempts.length,
      'maxAttempts': mockData.maxAttempts,
      'isExpired': mockData.isExpired,
      'createdAt': mockData.createdAt.toIso8601String(),
      'updatedAt': mockData.updatedAt.toIso8601String(),
    };
  }

  // Get all mock OTP data for debugging
  Map<String, MockOtpData> getAllMockData() {
    return Map.from(_otpData);
  }

  // Clear all mock data
  void clearAllMockData() {
    _otpData.clear();
    _lastOtpSent.clear();
  }

  // Private helper methods
  bool _wasOtpSentRecently(String phoneNumber) {
    final lastSent = _lastOtpSent[phoneNumber];
    if (lastSent == null) return false;

    final timeSinceLastSent = DateTime.now().difference(lastSent);
    return timeSinceLastSent.inSeconds < OtpTestConfig.resendCooldownSeconds;
  }

  String _generateMockOtp() {
    if (OtpTestConfig.useFixedOtp) {
      return OtpTestConfig.fixedOtpCode;
    }

    // Generate random OTP based on pattern
    final pattern = OtpTestConfig.otpPattern;
    String otp = '';
    
    for (int i = 0; i < 6; i++) {
      if (pattern[i] == 'd') {
        otp += (DateTime.now().millisecondsSinceEpoch % 10).toString();
      } else {
        otp += (DateTime.now().microsecondsSinceEpoch % 10).toString();
      }
    }
    
    return otp;
  }

  void _updateStatistics(MockOtpData mockData) {
    // Update attempt statistics
    final totalAttempts = mockData.attempts.length;
    final successfulAttempts = mockData.attempts.where((a) => a.success).length;
    final failedAttempts = totalAttempts - successfulAttempts;

    // You could store these statistics in a separate service
    if (OtpTestConfig.showDebugInfo) {
      print('OTP Statistics for ${mockData.phoneNumber}:');
      print('  Total attempts: $totalAttempts');
      print('  Successful: $successfulAttempts');
      print('  Failed: $failedAttempts');
    }
  }
}

// Production OTP service for real-world usage
class ProductionOtpService implements OtpService {
  @override
  Future<bool> sendOtp(String phoneNumber) async {
    // This would integrate with a real SMS service like Twilio, AWS SNS, etc.
    // For now, throw an exception to indicate it's not implemented
    throw UnimplementedError('Production OTP service not implemented');
  }

  @override
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    // This would verify OTP against the backend service
    throw UnimplementedError('Production OTP service not implemented');
  }

  @override
  Future<bool> resendOtp(String phoneNumber) async {
    // This would resend OTP through the production service
    throw UnimplementedError('Production OTP service not implemented');
  }

  @override
  Future<void> invalidateOtp(String phoneNumber) async {
    // This would invalidate OTP on the backend
    throw UnimplementedError('Production OTP service not implemented');
  }

  @override
  Future<Map<String, dynamic>?> getOtpStatus(String phoneNumber) async {
    // This would get OTP status from the backend
    throw UnimplementedError('Production OTP service not implemented');
  }
}
