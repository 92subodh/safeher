/// Configuration for OTP testing and mock services
class OtpTestConfig {
  // Enable/disable mock OTP service
  static const bool isMockOtpEnabled = true;
  
  // OTP generation settings
  static const int otpExpiryMinutes = 5;
  static const int maxOtpAttempts = 3;
  static const int resendCooldownSeconds = 60;
  
  // Mock OTP settings
  static const bool useFixedOtp = false;
  static const String fixedOtpCode = '123456';
  static const String otpPattern = 'dddddd'; // d = digit, a = alpha, m = mixed
  
  // Mock service behavior
  static const int mockDelayMs = 1000; // Simulate network delay
  static const bool showDebugInfo = true;
  static const bool logAllOperations = true;
  
  // Test phone numbers (for development)
  static const List<String> testPhoneNumbers = [
    '+1-555-0101',
    '+1-555-0102',
    '+1-555-0103',
    '+1-555-0104',
    '+1-555-0105',
  ];
  
  // Test OTP codes (for development)
  static const List<String> testOtpCodes = [
    '123456',
    '654321',
    '111111',
    '222222',
    '333333',
  ];
  
  // Mock OTP statistics
  static const bool enableStatistics = true;
  static const bool persistTestData = false;
  static const int maxTestDataSize = 1000;
  
  // Development features
  static const bool enableOtpDebugPanel = true;
  static const bool enableOtpTestingWidget = true;
  static const bool enableMockOtpUtils = true;
  
  // OTP validation settings
  static const bool strictValidation = true;
  static const bool allowExpiredOtp = false;
  static const bool allowExceededAttempts = false;
  
  // Mock service configuration
  static const String mockServiceName = 'MockOtpService';
  static const String mockServiceVersion = '1.0.0';
  static const bool mockServiceEnabled = true;
  
  // Test scenarios
  static const bool enableTestScenarios = true;
  static const List<String> availableScenarios = [
    'valid_otp',
    'invalid_otp',
    'expired_otp',
    'max_attempts_exceeded',
    'resend_cooldown',
    'network_error',
    'service_unavailable',
  ];
  
  // Performance testing
  static const bool enablePerformanceTesting = false;
  static const int performanceTestIterations = 100;
  static const Duration performanceTestTimeout = Duration(seconds: 30);
  
  // Security testing
  static const bool enableSecurityTesting = false;
  static const bool testBruteForceProtection = false;
  static const bool testReplayAttackProtection = false;
  static const bool testTimingAttackProtection = false;
  
  // Mock data persistence
  static const bool persistMockData = false;
  static const String mockDataStorageKey = 'mock_otp_data';
  static const Duration mockDataRetention = Duration(days: 1);
  
  // Debug information
  static const bool showOtpInLogs = true;
  static const bool showPhoneNumbersInLogs = true;
  static const bool showTimestampsInLogs = true;
  static const bool showAttemptHistory = true;
  
  // Mock service responses
  static const bool simulateNetworkErrors = false;
  static const double networkErrorProbability = 0.1; // 10% chance
  static const bool simulateServiceUnavailable = false;
  static const Duration serviceUnavailableDuration = Duration(minutes: 5);
  
  // Test data generation
  static const bool generateRandomTestData = false;
  static const int randomTestDataCount = 10;
  static const bool useRealisticPhoneNumbers = true;
  static const bool useRealisticOtpCodes = true;
  
  // Mock OTP service behavior overrides
  static const bool overrideOtpExpiry = false;
  static const int customOtpExpiryMinutes = 10;
  static const bool overrideMaxAttempts = false;
  static const int customMaxAttempts = 5;
  static const bool overrideResendCooldown = false;
  static const int customResendCooldownSeconds = 30;
  
  // Development tools
  static const bool enableOtpInspector = true;
  static const bool enableOtpSimulator = true;
  static const bool enableOtpValidator = true;
  static const bool enableOtpGenerator = true;
  
  // Mock service monitoring
  static const bool enableServiceMonitoring = true;
  static const bool trackOtpRequests = true;
  static const bool trackOtpVerifications = true;
  static const bool trackOtpResends = true;
  static const bool trackOtpInvalidations = true;
  
  // Test data export/import
  static const bool enableDataExport = true;
  static const bool enableDataImport = true;
  static const String exportFormat = 'json'; // json, csv, xml
  static const bool includeMetadataInExport = true;
  
  // Mock service configuration validation
  static const bool validateConfiguration = true;
  static const bool checkConfigurationConsistency = true;
  static const bool warnAboutInvalidSettings = true;
  
  // Development environment detection
  static bool get isDevelopmentMode {
    // Check if we're running in debug mode
    return const bool.fromEnvironment('dart.vm.product') == false;
  }
  
  static bool get isTestMode {
    // Check if we're running tests
    return const bool.fromEnvironment('dart.vm.product') == false &&
           const bool.fromEnvironment('dart.vm.checking') == true;
  }
  
  static bool get isProductionMode {
    // Check if we're running in production
    return const bool.fromEnvironment('dart.vm.product') == true;
  }
  
  // Conditional configuration based on environment
  static bool get shouldEnableMockOtp {
    if (isProductionMode) return false;
    if (isTestMode) return true;
    return isMockOtpEnabled && isDevelopmentMode;
  }
  
  static bool get shouldShowDebugInfo {
    if (isProductionMode) return false;
    return showDebugInfo && (isDevelopmentMode || isTestMode);
  }
  
  static bool get shouldLogOperations {
    if (isProductionMode) return false;
    return logAllOperations && (isDevelopmentMode || isTestMode);
  }
  
  // Configuration validation
  static List<String> validateConfiguration() {
    final errors = <String>[];
    
    if (otpExpiryMinutes <= 0) {
      errors.add('OTP expiry minutes must be greater than 0');
    }
    
    if (maxOtpAttempts <= 0) {
      errors.add('Max OTP attempts must be greater than 0');
    }
    
    if (resendCooldownSeconds < 0) {
      errors.add('Resend cooldown seconds cannot be negative');
    }
    
    if (mockDelayMs < 0) {
      errors.add('Mock delay milliseconds cannot be negative');
    }
    
    if (networkErrorProbability < 0.0 || networkErrorProbability > 1.0) {
      errors.add('Network error probability must be between 0.0 and 1.0');
    }
    
    if (customOtpExpiryMinutes <= 0 && overrideOtpExpiry) {
      errors.add('Custom OTP expiry minutes must be greater than 0 when override is enabled');
    }
    
    if (customMaxAttempts <= 0 && overrideMaxAttempts) {
      errors.add('Custom max attempts must be greater than 0 when override is enabled');
    }
    
    if (customResendCooldownSeconds < 0 && overrideResendCooldown) {
      errors.add('Custom resend cooldown seconds cannot be negative when override is enabled');
    }
    
    return errors;
  }
  
  // Configuration summary
  static Map<String, dynamic> getConfigurationSummary() {
    return {
      'isMockOtpEnabled': isMockOtpEnabled,
      'otpExpiryMinutes': otpExpiryMinutes,
      'maxOtpAttempts': maxOtpAttempts,
      'resendCooldownSeconds': resendCooldownSeconds,
      'useFixedOtp': useFixedOtp,
      'fixedOtpCode': useFixedOtp ? fixedOtpCode : 'N/A',
      'otpPattern': otpPattern,
      'mockDelayMs': mockDelayMs,
      'showDebugInfo': showDebugInfo,
      'logAllOperations': logAllOperations,
      'testPhoneNumbers': testPhoneNumbers,
      'testOtpCodes': testOtpCodes,
      'enableStatistics': enableStatistics,
      'persistTestData': persistTestData,
      'enableOtpDebugPanel': enableOtpDebugPanel,
      'enableOtpTestingWidget': enableOtpTestingWidget,
      'strictValidation': strictValidation,
      'allowExpiredOtp': allowExpiredOtp,
      'allowExceededAttempts': allowExceededAttempts,
      'isDevelopmentMode': isDevelopmentMode,
      'isTestMode': isTestMode,
      'isProductionMode': isProductionMode,
      'shouldEnableMockOtp': shouldEnableMockOtp,
      'shouldShowDebugInfo': shouldShowDebugInfo,
      'shouldLogOperations': shouldLogOperations,
      'configurationErrors': validateConfiguration(),
    };
  }
  
  // Reset configuration to defaults
  static void resetToDefaults() {
    // This would reset all configuration values to their default values
    // For now, we'll just log the action
    if (shouldLogOperations) {
      print('OTP Test Configuration reset to defaults');
    }
  }
  
  // Update configuration
  static void updateConfiguration(Map<String, dynamic> updates) {
    // This would update configuration values dynamically
    // For now, we'll just log the updates
    if (shouldLogOperations) {
      print('OTP Test Configuration updated: $updates');
    }
  }
}
