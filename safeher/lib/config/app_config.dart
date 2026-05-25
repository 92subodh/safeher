/// App-wide configuration for SafeHer
class AppConfig {
  // App information
  static const String appName = 'SafeHer';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  static const String appPackageName = 'com.safeher.app';
  
  // API configuration
  static const String baseUrl = 'https://api.safeher.com';
  static const String apiVersion = 'v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;
  
  // OTP configuration
  static const OTPConfig otp = OTPConfig();
  
  // SMS configuration
  static const SMSConfig sms = SMSConfig();
  
  // Location configuration
  static const LocationConfig location = LocationConfig();
  
  // Security configuration
  static const SecurityConfig security = SecurityConfig();
  
  // Notification configuration
  static const NotificationConfig notifications = NotificationConfig();
  
  // Storage configuration
  static const StorageConfig storage = StorageConfig();
  
  // Feature flags
  static const FeatureFlags features = FeatureFlags();
  
  // Debug configuration
  static const DebugConfig debug = DebugConfig();
}

/// OTP configuration
class OTPConfig {
  const OTPConfig();
  
  // OTP settings
  int get length => 6;
  Duration get expiry => const Duration(minutes: 5);
  int get maxAttempts => 3;
  Duration get resendCooldown => const Duration(seconds: 60);
  
  // OTP message templates
  String get messageTemplate => 'Your SafeHer verification code is: {otp}. Valid for {expiry} minutes.';
  String get resendMessage => 'OTP resent successfully. New code valid for {expiry} minutes.';
  
  // OTP validation
  bool get allowResend => true;
  bool get allowMultipleActive => false;
  bool get requireDeviceFingerprint => false;
  
  // OTP delivery methods
  List<String> get deliveryMethods => ['sms', 'email'];
  String get defaultDeliveryMethod => 'sms';
  
  // OTP security
  bool get encryptOtp => true;
  bool get logOtpAttempts => true;
  bool get blockSuspiciousActivity => true;
}

/// SMS configuration
class SMSConfig {
  const SMSConfig();
  
  // SMS provider settings
  String get provider => 'twilio'; // twilio, aws_sns, firebase, custom
  String get defaultCountryCode => '+1';
  
  // Twilio configuration
  String get twilioAccountSid => 'your_twilio_account_sid';
  String get twilioAuthToken => 'your_twilio_auth_token';
  String get twilioFromNumber => '+1234567890';
  
  // AWS SNS configuration
  String get awsRegion => 'us-east-1';
  String get awsAccessKeyId => 'your_aws_access_key_id';
  String get awsSecretAccessKey => 'your_aws_secret_access_key';
  
  // Firebase configuration
  String get firebaseProjectId => 'your_firebase_project_id';
  String get firebaseAppId => 'your_firebase_app_id';
  
  // SMS rate limiting
  int get maxSmsPerHour => 10;
  int get maxSmsPerDay => 50;
  Duration get smsCooldown => const Duration(seconds: 30);
  
  // SMS message settings
  bool get allowUnicode => true;
  int get maxMessageLength => 160;
  bool get enableDeliveryReports => true;
}

/// Location configuration
class LocationConfig {
  const LocationConfig();
  
  // Location accuracy settings
  double get desiredAccuracy => 10.0; // meters
  Duration get locationUpdateInterval => const Duration(seconds: 10);
  Duration get locationTimeout => const Duration(seconds: 15);
  
  // Location tracking settings
  bool get enableBackgroundTracking => true;
  bool get enableForegroundTracking => true;
  Duration get backgroundUpdateInterval => const Duration(minutes: 5);
  
  // Location sharing settings
  Duration get defaultSharingDuration => const Duration(hours: 1);
  int get maxSharingDuration => 24; // hours
  bool get allowIndefiniteSharing => false;
  
  // Location history settings
  int get maxLocationHistory => 1000;
  Duration get locationHistoryRetention => const Duration(days: 30);
  bool get enableLocationAnalytics => true;
  
  // Geofencing settings
  bool get enableGeofencing => true;
  double get defaultGeofenceRadius => 100.0; // meters
  int get maxGeofences => 20;
  
  // Location permissions
  List<String> get requiredPermissions => ['location', 'location_always'];
  bool get requestLocationAlways => true;
  bool get showPermissionRationale => true;
}

/// Security configuration
class SecurityConfig {
  const SecurityConfig();
  
  // Authentication settings
  bool get requirePhoneVerification => true;
  bool get requireEmailVerification => false;
  bool get enableBiometricAuth => true;
  bool get enablePinAuth => true;
  
  // Session management
  Duration get sessionTimeout => const Duration(days: 30);
  bool get enableSessionRefresh => true;
  int get maxConcurrentSessions => 3;
  
  // Data encryption
  bool get encryptUserData => true;
  bool get encryptLocationData => true;
  bool get encryptMessages => true;
  String get encryptionAlgorithm => 'AES-256-GCM';
  
  // Privacy settings
  bool get anonymizeLocationData => false;
  bool get enableDataRetention => true;
  Duration get dataRetentionPeriod => const Duration(years: 2);
  bool get allowDataExport => true;
  
  // Security features
  bool get enableTamperDetection => true;
  bool get enableJailbreakDetection => true;
  bool get enableRootDetection => true;
  bool get enableEmulatorDetection => true;
  
  // Emergency features
  bool get enablePanicButton => true;
  bool get enableAutoSOS => false;
  Duration get sosTimeout => const Duration(minutes: 5);
  bool get enableEmergencyContacts => true;
}

/// Notification configuration
class NotificationConfig {
  const NotificationConfig();
  
  // Push notification settings
  bool get enablePushNotifications => true;
  bool get enableSilentNotifications => true;
  bool get enableNotificationGroups => true;
  
  // Notification channels
  List<String> get notificationChannels => [
    'emergency',
    'safety',
    'location',
    'general',
    'marketing',
  ];
  
  // Emergency notifications
  bool get enableEmergencyAlerts => true;
  bool get enableEmergencySounds => true;
  bool get enableEmergencyVibration => true;
  bool get bypassDoNotDisturb => true;
  
  // Safety notifications
  bool get enableSafetyReminders => true;
  Duration get safetyCheckInterval => const Duration(hours: 4);
  bool get enableLocationAlerts => true;
  bool get enableGeofenceAlerts => true;
  
  // Notification preferences
  bool get enableEmailNotifications => true;
  bool get enableSmsNotifications => false;
  bool get enableInAppNotifications => true;
  bool get enableBadgeCount => true;
  
  // Notification scheduling
  bool get enableQuietHours => true;
  TimeOfDay get quietHoursStart => const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay get quietHoursEnd => const TimeOfDay(hour: 7, minute: 0);
  bool get allowEmergencyDuringQuietHours => true;
}

/// Storage configuration
class StorageConfig {
  const StorageConfig();
  
  // Local storage settings
  bool get enableLocalStorage => true;
  bool get enableSecureStorage => true;
  bool get enableCloudStorage => false;
  
  // Database settings
  String get databaseName => 'safeher.db';
  int get databaseVersion => 1;
  bool get enableDatabaseEncryption => true;
  
  // Cache settings
  bool get enableMemoryCache => true;
  bool get enableDiskCache => true;
  Duration get cacheExpiry => const Duration(days: 7);
  int get maxCacheSize => 100 * 1024 * 1024; // 100 MB
  
  // File storage settings
  bool get enableFileStorage => true;
  String get fileStoragePath => '/safeher/files';
  int get maxFileSize => 10 * 1024 * 1024; // 10 MB
  List<String> get allowedFileTypes => ['jpg', 'jpeg', 'png', 'pdf', 'doc', 'docx'];
  
  // Backup settings
  bool get enableAutoBackup => true;
  Duration get backupInterval => const Duration(days: 7);
  bool get enableCloudBackup => false;
  int get maxBackupVersions => 5;
}

/// Feature flags
class FeatureFlags {
  const FeatureFlags();
  
  // Core features
  bool get enableLocationSharing => true;
  bool get enableSOS => true;
  bool get enableFakeCall => true;
  bool get enableEmergencyContacts => true;
  
  // Advanced features
  bool get enableGeofencing => true;
  bool get enableRouteTracking => true;
  bool get enableSafetyTips => true;
  bool get enableEmergencyServices => true;
  
  // Social features
  bool get enableFriendNetwork => false;
  bool get enableGroupSharing => false;
  bool get enableCommunityAlerts => false;
  
  // Premium features
  bool get enableAdvancedAnalytics => false;
  bool get enableCustomGeofences => false;
  bool get enablePrioritySupport => false;
  bool get enableAdFree => false;
  
  // Experimental features
  bool get enableAIThreatDetection => false;
  bool get enablePredictiveAlerts => false;
  bool get enableVoiceCommands => false;
  bool get enableGestureControls => false;
}

/// Debug configuration
class DebugConfig {
  const DebugConfig();
  
  // Debug mode settings
  bool get enableDebugMode => false;
  bool get enableVerboseLogging => false;
  bool get enablePerformanceMonitoring => false;
  bool get enableCrashReporting => true;
  
  // Testing features
  bool get enableMockServices => false;
  bool get enableTestData => false;
  bool get enableAutomatedTesting => false;
  
  // Development tools
  bool get enableHotReload => false;
  bool get enableDevTools => false;
  bool get enableNetworkInspector => false;
  
  // Logging settings
  bool get enableConsoleLogging => true;
  bool get enableFileLogging => false;
  bool get enableRemoteLogging => false;
  String get logLevel => 'info'; // debug, info, warning, error
  
  // Analytics settings
  bool get enableAnalytics => true;
  bool get enableCrashlytics => true;
  bool get enablePerformanceMonitoring => true;
  bool get enableUserBehaviorTracking => true;
}

/// Environment-specific configuration
class EnvironmentConfig {
  static const String _environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );
  
  static bool get isDevelopment => _environment == 'development';
  static bool get isStaging => _environment == 'staging';
  static bool get isProduction => _environment == 'production';
  
  static String get apiBaseUrl {
    switch (_environment) {
      case 'development':
        return 'https://dev-api.safeher.com';
      case 'staging':
        return 'https://staging-api.safeher.com';
      case 'production':
        return 'https://api.safeher.com';
      default:
        return 'https://dev-api.safeher.com';
    }
  }
  
  static bool get enableDebugFeatures => isDevelopment || isStaging;
  static bool get enableProductionFeatures => isProduction;
  static bool get enableStagingFeatures => isStaging;
  
  static String get appName {
    if (isDevelopment) {
      return '${AppConfig.appName} (Dev)';
    } else if (isStaging) {
      return '${AppConfig.appName} (Staging)';
    } else {
      return AppConfig.appName;
    }
  }
}

/// Feature toggles for A/B testing
class FeatureToggles {
  static const Map<String, bool> _toggles = {
    'new_ui_design': false,
    'enhanced_sos': true,
    'smart_location': false,
    'voice_commands': false,
    'ai_safety': false,
    'community_features': false,
  };
  
  static bool isEnabled(String feature) {
    return _toggles[feature] ?? false;
  }
  
  static void setFeature(String feature, bool enabled) {
    // This would typically update a remote configuration service
    // For now, we'll just log the change
    print('Feature toggle updated: $feature = $enabled');
  }
  
  static Map<String, bool> getAllToggles() {
    return Map.from(_toggles);
  }
}

/// App constants
class AppConstants {
  // Time constants
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // Size constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  
  // Animation constants
  static const Curve defaultCurve = Curves.easeInOut;
  static const Curve bounceCurve = Curves.bounceOut;
  static const Curve elasticCurve = Curves.elasticOut;
  
  // Validation constants
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int maxPhoneLength = 15;
  static const int minPhoneLength = 7;
  
  // API constants
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 1);
  static const Duration maxRequestTimeout = Duration(seconds: 30);
  
  // Storage constants
  static const int maxImageSize = 5 * 1024 * 1024; // 5 MB
  static const int maxDocumentSize = 10 * 1024 * 1024; // 10 MB
  static const int maxCacheSize = 100 * 1024 * 1024; // 100 MB
  
  // Location constants
  static const double defaultLocationAccuracy = 10.0; // meters
  static const double maxLocationAccuracy = 100.0; // meters
  static const Duration locationUpdateInterval = Duration(seconds: 10);
  static const Duration locationTimeout = Duration(seconds: 15);
  
  // Emergency constants
  static const Duration sosTimeout = Duration(minutes: 5);
  static const Duration emergencyCallTimeout = Duration(seconds: 30);
  static const int maxEmergencyContacts = 5;
  static const int maxSosHistory = 100;
}
