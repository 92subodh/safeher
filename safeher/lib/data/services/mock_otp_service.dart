import '../../config/otp_test_config.dart';
import '../models/mock_otp_data.dart';

class MockOtpService {
  final Map<String, MockOtpData> _otpData = {};
  final Map<String, DateTime> _lastOtpSent = {};

  // Send OTP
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
          'generatedAt': DateTime.now().toIso8601String(),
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
        print('Expires at: ${mockData.expiresAt}');
        print('Max attempts: ${mockData.maxAttempts}');
      }

      return true;
    } catch (e) {
      print('Error sending mock OTP: $e');
      return false;
    }
  }

  // Verify OTP
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    try {
      final mockData = _otpData[phoneNumber];
      if (mockData == null) {
        if (OtpTestConfig.showDebugInfo) {
          print('No OTP data found for $phoneNumber');
        }
        return false;
      }

      // Check if OTP is expired
      if (mockData.isExpired) {
        if (OtpTestConfig.showDebugInfo) {
          print('OTP expired for $phoneNumber');
        }
        return false;
      }

      // Check if max attempts exceeded
      if (mockData.attempts.length >= mockData.maxAttempts) {
        if (OtpTestConfig.showDebugInfo) {
          print('Max attempts exceeded for $phoneNumber');
        }
        return false;
      }

      // Record attempt
      final attempt = OtpAttempt(
        otp: otp,
        timestamp: DateTime.now(),
        ipAddress: 'mock_ip_${DateTime.now().millisecondsSinceEpoch}',
        userAgent: 'MockOtpService/1.0',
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
        
        if (OtpTestConfig.showDebugInfo) {
          print('OTP verified successfully for $phoneNumber');
        }
        
        return true;
      } else {
        // Update statistics for failed attempt
        _updateStatistics(mockData);
        
        if (OtpTestConfig.showDebugInfo) {
          print('OTP verification failed for $phoneNumber');
          print('Expected: ${mockData.otp}, Received: $otp');
        }
        
        return false;
      }
    } catch (e) {
      print('Error verifying mock OTP: $e');
      return false;
    }
  }

  // Resend OTP
  Future<bool> resendOtp(String phoneNumber) async {
    try {
      // Check if resend is allowed
      if (_wasOtpSentRecently(phoneNumber)) {
        if (OtpTestConfig.showDebugInfo) {
          print('Resend not allowed yet for $phoneNumber');
        }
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

  // Invalidate OTP
  Future<void> invalidateOtp(String phoneNumber) async {
    _otpData.remove(phoneNumber);
    _lastOtpSent.remove(phoneNumber);
    
    if (OtpTestConfig.showDebugInfo) {
      print('OTP invalidated for $phoneNumber');
    }
  }

  // Get OTP status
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
      'verifiedAt': mockData.verifiedAt?.toIso8601String(),
      'remainingAttempts': mockData.maxAttempts - mockData.attempts.length,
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
    
    if (OtpTestConfig.showDebugInfo) {
      print('All mock OTP data cleared');
    }
  }

  // Get statistics
  MockOtpStatistics getStatistics() {
    int totalOtps = 0;
    int verifiedOtps = 0;
    int expiredOtps = 0;
    int totalAttempts = 0;
    int successfulAttempts = 0;

    for (final data in _otpData.values) {
      totalOtps++;
      totalAttempts += data.attempts.length;
      successfulAttempts += data.attempts.where((a) => a.success).length;

      if (data.status == OtpStatus.verified) {
        verifiedOtps++;
      } else if (data.isExpired) {
        expiredOtps++;
      }
    }

    return MockOtpStatistics(
      totalOtps: totalOtps,
      verifiedOtps: verifiedOtps,
      expiredOtps: expiredOtps,
      totalAttempts: totalAttempts,
      successfulAttempts: successfulAttempts,
      failedAttempts: totalAttempts - successfulAttempts,
      successRate: totalAttempts > 0 ? (successfulAttempts / totalAttempts) * 100 : 0,
      createdAt: DateTime.now(),
    );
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
      print('  Success rate: ${totalAttempts > 0 ? (successfulAttempts / totalAttempts) * 100 : 0}%');
    }
  }

  // Test-specific methods
  void setTestOtp(String phoneNumber, String otp) {
    if (_otpData.containsKey(phoneNumber)) {
      _otpData[phoneNumber]!.otp = otp;
      _otpData[phoneNumber]!.updatedAt = DateTime.now();
    }
  }

  void setTestExpiry(String phoneNumber, DateTime expiry) {
    if (_otpData.containsKey(phoneNumber)) {
      _otpData[phoneNumber]!.expiresAt = expiry;
      _otpData[phoneNumber]!.updatedAt = DateTime.now();
    }
  }

  void resetAttempts(String phoneNumber) {
    if (_otpData.containsKey(phoneNumber)) {
      _otpData[phoneNumber]!.attempts.clear();
      _otpData[phoneNumber]!.updatedAt = DateTime.now();
    }
  }
}
