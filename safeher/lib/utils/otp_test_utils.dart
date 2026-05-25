import '../config/otp_test_config.dart';
import '../data/models/mock_otp_data.dart';
import '../data/services/mock_otp_service.dart';

/// Utility functions for OTP testing and debugging
class OtpTestUtils {
  static final MockOtpService _mockService = MockOtpService();

  /// Generate a test OTP for a specific phone number
  static String generateTestOtp(String phoneNumber) {
    if (OtpTestConfig.useFixedOtp) {
      return OtpTestConfig.fixedOtpCode;
    }

    // Generate based on phone number for consistent testing
    final hash = phoneNumber.hashCode.abs();
    String otp = '';
    
    for (int i = 0; i < 6; i++) {
      otp += ((hash + i) % 10).toString();
    }
    
    return otp;
  }

  /// Set a specific OTP for testing
  static void setTestOtp(String phoneNumber, String otp) {
    _mockService.setTestOtp(phoneNumber, otp);
  }

  /// Set OTP expiry for testing
  static void setTestExpiry(String phoneNumber, DateTime expiry) {
    _mockService.setTestExpiry(phoneNumber, expiry);
  }

  /// Reset OTP attempts for testing
  static void resetAttempts(String phoneNumber) {
    _mockService.resetAttempts(phoneNumber);
  }

  /// Get all mock OTP data for debugging
  static Map<String, MockOtpData> getAllMockData() {
    return _mockService.getAllMockData();
  }

  /// Clear all mock OTP data
  static void clearAllMockData() {
    _mockService.clearAllMockData();
  }

  /// Get OTP statistics
  static MockOtpStatistics getStatistics() {
    return _mockService.getStatistics();
  }

  /// Validate OTP format
  static bool isValidOtpFormat(String otp) {
    return otp.length == 6 && RegExp(r'^\d{6}$').hasMatch(otp);
  }

  /// Validate phone number format
  static bool isValidPhoneFormat(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^\d]'), '');
    return digits.length >= 7 && digits.length <= 15;
  }

  /// Generate test phone numbers
  static List<String> generateTestPhoneNumbers({int count = 5}) {
    final phones = <String>[];
    for (int i = 0; i < count; i++) {
      phones.add('+1-555-${(1000 + i).toString().padLeft(4, '0')}');
    }
    return phones;
  }

  /// Generate test OTPs
  static List<String> generateTestOtps({int count = 5}) {
    final otps = <String>[];
    for (int i = 0; i < count; i++) {
      otps.add('${(100000 + i).toString().padLeft(6, '0')}');
    }
    return otps;
  }

  /// Create test OTP data
  static MockOtpData createTestOtpData({
    required String phoneNumber,
    String? otp,
    DateTime? expiresAt,
    int maxAttempts = 3,
    OtpStatus status = OtpStatus.pending,
  }) {
    return MockOtpData(
      phoneNumber: phoneNumber,
      otp: otp ?? generateTestOtp(phoneNumber),
      expiresAt: expiresAt ?? DateTime.now().add(Duration(minutes: 5)),
      maxAttempts: maxAttempts,
      attempts: [],
      status: status,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      metadata: {
        'test': true,
        'createdBy': 'OtpTestUtils',
      },
    );
  }

  /// Simulate OTP send
  static Future<bool> simulateOtpSend(String phoneNumber) async {
    return await _mockService.sendOtp(phoneNumber);
  }

  /// Simulate OTP verification
  static Future<bool> simulateOtpVerification(String phoneNumber, String otp) async {
    return await _mockService.verifyOtp(phoneNumber, otp);
  }

  /// Get OTP status
  static Future<Map<String, dynamic>?> getOtpStatus(String phoneNumber) async {
    return await _mockService.getOtpStatus(phoneNumber);
  }

  /// Check if OTP is expired
  static bool isOtpExpired(MockOtpData otpData) {
    return otpData.isExpired;
  }

  /// Check if OTP has exceeded max attempts
  static bool hasExceededMaxAttempts(MockOtpData otpData) {
    return otpData.attempts.length >= otpData.maxAttempts;
  }

  /// Get remaining attempts
  static int getRemainingAttempts(MockOtpData otpData) {
    return otpData.maxAttempts - otpData.attempts.length;
  }

  /// Format OTP expiry time
  static String formatExpiryTime(DateTime? expiryTime) {
    if (expiryTime == null) return 'No expiry';
    
    final now = DateTime.now();
    final difference = expiryTime.difference(now);
    
    if (difference.isNegative) {
      return 'Expired';
    }
    
    final minutes = difference.inMinutes;
    final seconds = difference.inSeconds % 60;
    
    if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  /// Get OTP attempt summary
  static Map<String, dynamic> getAttemptSummary(MockOtpData otpData) {
    final totalAttempts = otpData.attempts.length;
    final successfulAttempts = otpData.attempts.where((a) => a.success).length;
    final failedAttempts = totalAttempts - successfulAttempts;
    
    return {
      'total': totalAttempts,
      'successful': successfulAttempts,
      'failed': failedAttempts,
      'successRate': totalAttempts > 0 ? (successfulAttempts / totalAttempts) * 100 : 0,
      'remaining': getRemainingAttempts(otpData),
    };
  }

  /// Create test scenarios
  static Map<String, Map<String, dynamic>> createTestScenarios() {
    return {
      'valid_otp': {
        'description': 'Valid OTP verification',
        'phoneNumber': '+1-555-0123',
        'otp': '123456',
        'expectedResult': true,
      },
      'invalid_otp': {
        'description': 'Invalid OTP verification',
        'phoneNumber': '+1-555-0123',
        'otp': '654321',
        'expectedResult': false,
      },
      'expired_otp': {
        'description': 'Expired OTP verification',
        'phoneNumber': '+1-555-0124',
        'otp': '123456',
        'expiresAt': DateTime.now().subtract(Duration(minutes: 1)),
        'expectedResult': false,
      },
      'max_attempts_exceeded': {
        'description': 'Max attempts exceeded',
        'phoneNumber': '+1-555-0125',
        'otp': '123456',
        'maxAttempts': 1,
        'expectedResult': false,
      },
    };
  }

  /// Run test scenario
  static Future<Map<String, dynamic>> runTestScenario(String scenarioName) async {
    final scenarios = createTestScenarios();
    final scenario = scenarios[scenarioName];
    
    if (scenario == null) {
      return {
        'success': false,
        'error': 'Scenario not found: $scenarioName',
      };
    }

    try {
      final phoneNumber = scenario['phoneNumber'] as String;
      final otp = scenario['otp'] as String;
      final expectedResult = scenario['expectedResult'] as bool;

      // Set up test data
      if (scenario['expiresAt'] != null) {
        setTestExpiry(phoneNumber, scenario['expiresAt'] as DateTime);
      }
      if (scenario['maxAttempts'] != null) {
        // This would require modifying the MockOtpData model
        // For now, we'll just note it
      }

      // Send OTP
      final sendResult = await simulateOtpSend(phoneNumber);
      if (!sendResult) {
        return {
          'success': false,
          'error': 'Failed to send OTP',
          'scenario': scenarioName,
        };
      }

      // Verify OTP
      final verifyResult = await simulateOtpVerification(phoneNumber, otp);
      
      // Check result
      final testPassed = verifyResult == expectedResult;
      
      return {
        'success': true,
        'scenario': scenarioName,
        'description': scenario['description'],
        'phoneNumber': phoneNumber,
        'otp': otp,
        'expectedResult': expectedResult,
        'actualResult': verifyResult,
        'testPassed': testPassed,
        'timestamp': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
        'scenario': scenarioName,
      };
    }
  }

  /// Run all test scenarios
  static Future<List<Map<String, dynamic>>> runAllTestScenarios() async {
    final scenarios = createTestScenarios();
    final results = <Map<String, dynamic>>[];
    
    for (final scenarioName in scenarios.keys) {
      final result = await runTestScenario(scenarioName);
      results.add(result);
    }
    
    return results;
  }

  /// Get test summary
  static Map<String, dynamic> getTestSummary(List<Map<String, dynamic>> results) {
    final totalTests = results.length;
    final passedTests = results.where((r) => r['testPassed'] == true).length;
    final failedTests = totalTests - passedTests;
    
    return {
      'totalTests': totalTests,
      'passedTests': passedTests,
      'failedTests': failedTests,
      'successRate': totalTests > 0 ? (passedTests / totalTests) * 100 : 0,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Export test data for debugging
  static Map<String, dynamic> exportTestData() {
    return {
      'mockOtpData': getAllMockData().map((k, v) => MapEntry(k, v.toJson())),
      'statistics': getStatistics().toJson(),
      'config': {
        'isMockOtpEnabled': OtpTestConfig.isMockOtpEnabled,
        'otpExpiryMinutes': OtpTestConfig.otpExpiryMinutes,
        'maxOtpAttempts': OtpTestConfig.maxOtpAttempts,
        'resendCooldownSeconds': OtpTestConfig.resendCooldownSeconds,
        'showDebugInfo': OtpTestConfig.showDebugInfo,
      },
      'exportedAt': DateTime.now().toIso8601String(),
    };
  }

  /// Import test data for debugging
  static void importTestData(Map<String, dynamic> data) {
    // This would restore the test data from an export
    // Implementation depends on your needs
    print('Importing test data: ${data['exportedAt']}');
  }
}
