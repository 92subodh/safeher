class MockOtpData {
  final String id;
  final String phoneNumber;
  final String otp;
  final DateTime generatedAt;
  final DateTime expiresAt;
  final OtpStatus status;
  final int attempts;
  final int maxAttempts;
  final List<OtpAttempt> attemptHistory;
  final String? userId;
  final Map<String, dynamic>? metadata;

  const MockOtpData({
    required this.id,
    required this.phoneNumber,
    required this.otp,
    required this.generatedAt,
    required this.expiresAt,
    this.status = OtpStatus.pending,
    this.attempts = 0,
    this.maxAttempts = 3,
    this.attemptHistory = const [],
    this.userId,
    this.metadata,
  });

  factory MockOtpData.fromJson(Map<String, dynamic> json) {
    return MockOtpData(
      id: json['id'] as String,
      phoneNumber: json['phoneNumber'] as String,
      otp: json['otp'] as String,
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      status: OtpStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => OtpStatus.pending,
      ),
      attempts: json['attempts'] as int? ?? 0,
      maxAttempts: json['maxAttempts'] as int? ?? 3,
      attemptHistory: (json['attemptHistory'] as List<dynamic>?)
              ?.map((e) => OtpAttempt.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      userId: json['userId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phoneNumber': phoneNumber,
      'otp': otp,
      'generatedAt': generatedAt.toIso8601String(),
      'expiresAt': expiresAt.toIso8601String(),
      'status': status.toString().split('.').last,
      'attempts': attempts,
      'maxAttempts': maxAttempts,
      'attemptHistory': attemptHistory.map((e) => e.toJson()).toList(),
      'userId': userId,
      'metadata': metadata,
    };
  }

  MockOtpData copyWith({
    String? id,
    String? phoneNumber,
    String? otp,
    DateTime? generatedAt,
    DateTime? expiresAt,
    OtpStatus? status,
    int? attempts,
    int? maxAttempts,
    List<OtpAttempt>? attemptHistory,
    String? userId,
    Map<String, dynamic>? metadata,
  }) {
    return MockOtpData(
      id: id ?? this.id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      otp: otp ?? this.otp,
      generatedAt: generatedAt ?? this.generatedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      attemptHistory: attemptHistory ?? this.attemptHistory,
      userId: userId ?? this.userId,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Check if OTP is expired
  bool get isExpired {
    return DateTime.now().isAfter(expiresAt);
  }

  /// Check if OTP is valid (not expired and not exceeded max attempts)
  bool get isValid {
    return !isExpired && attempts < maxAttempts && status == OtpStatus.pending;
  }

  /// Check if max attempts exceeded
  bool get isMaxAttemptsExceeded {
    return attempts >= maxAttempts;
  }

  /// Get remaining attempts
  int get remainingAttempts {
    return maxAttempts - attempts;
  }

  /// Get time until expiry
  Duration get timeUntilExpiry {
    final remaining = expiresAt.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  /// Get time since generation
  Duration get timeSinceGeneration {
    return DateTime.now().difference(generatedAt);
  }

  /// Add an attempt
  MockOtpData addAttempt(OtpAttempt attempt) {
    final newHistory = List<OtpAttempt>.from(attemptHistory)..add(attempt);
    final newAttempts = attempts + 1;
    final newStatus = newAttempts >= maxAttempts
        ? OtpStatus.maxAttemptsExceeded
        : attempt.isSuccessful
            ? OtpStatus.verified
            : status;

    return copyWith(
      attempts: newAttempts,
      status: newStatus,
      attemptHistory: newHistory,
    );
  }

  /// Mark as verified
  MockOtpData markAsVerified() {
    return copyWith(status: OtpStatus.verified);
  }

  /// Mark as expired
  MockOtpData markAsExpired() {
    return copyWith(status: OtpStatus.expired);
  }

  /// Mark as blocked
  MockOtpData markAsBlocked() {
    return copyWith(status: OtpStatus.blocked);
  }

  @override
  String toString() {
    return 'MockOtpData(id: $id, phone: $phoneNumber, otp: $otp, status: $status, attempts: $attempts)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MockOtpData && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

enum OtpStatus {
  pending,
  verified,
  expired,
  maxAttemptsExceeded,
  blocked,
  cancelled,
}

class OtpAttempt {
  final String id;
  final String otp;
  final DateTime attemptedAt;
  final bool isSuccessful;
  final String? ipAddress;
  final String? userAgent;
  final Map<String, dynamic>? metadata;

  const OtpAttempt({
    required this.id,
    required this.otp,
    required this.attemptedAt,
    required this.isSuccessful,
    this.ipAddress,
    this.userAgent,
    this.metadata,
  });

  factory OtpAttempt.fromJson(Map<String, dynamic> json) {
    return OtpAttempt(
      id: json['id'] as String,
      otp: json['otp'] as String,
      attemptedAt: DateTime.parse(json['attemptedAt'] as String),
      isSuccessful: json['isSuccessful'] as bool,
      ipAddress: json['ipAddress'] as String?,
      userAgent: json['userAgent'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'otp': otp,
      'attemptedAt': attemptedAt.toIso8601String(),
      'isSuccessful': isSuccessful,
      'ipAddress': ipAddress,
      'userAgent': userAgent,
      metadata: metadata,
    };
  }

  OtpAttempt copyWith({
    String? id,
    String? otp,
    DateTime? attemptedAt,
    bool? isSuccessful,
    String? ipAddress,
    String? userAgent,
    Map<String, dynamic>? metadata,
  }) {
    return OtpAttempt(
      id: id ?? this.id,
      otp: otp ?? this.otp,
      attemptedAt: attemptedAt ?? this.attemptedAt,
      isSuccessful: isSuccessful ?? this.isSuccessful,
      ipAddress: ipAddress ?? this.ipAddress,
      userAgent: userAgent ?? this.userAgent,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Get time since attempt
  Duration get timeSinceAttempt {
    return DateTime.now().difference(attemptedAt);
  }

  @override
  String toString() {
    return 'OtpAttempt(id: $id, otp: $otp, successful: $isSuccessful, at: $attemptedAt)';
  }
}

// Mock OTP statistics
class MockOtpStatistics {
  final int totalOtpsGenerated;
  final int totalOtpsVerified;
  final int totalOtpsExpired;
  final int totalOtpsBlocked;
  final int totalFailedAttempts;
  final double successRate;
  final Duration averageResponseTime;
  final Map<String, int> attemptsByHour;
  final Map<String, int> attemptsByDay;

  const MockOtpStatistics({
    required this.totalOtpsGenerated,
    required this.totalOtpsVerified,
    required this.totalOtpsExpired,
    required this.totalOtpsBlocked,
    required this.totalFailedAttempts,
    required this.successRate,
    required this.averageResponseTime,
    required this.attemptsByHour,
    required this.attemptsByDay,
  });

  factory MockOtpStatistics.fromJson(Map<String, dynamic> json) {
    return MockOtpStatistics(
      totalOtpsGenerated: json['totalOtpsGenerated'] as int,
      totalOtpsVerified: json['totalOtpsVerified'] as int,
      totalOtpsExpired: json['totalOtpsExpired'] as int,
      totalOtpsBlocked: json['totalOtpsBlocked'] as int,
      totalFailedAttempts: json['totalFailedAttempts'] as int,
      successRate: json['successRate'] as double,
      averageResponseTime: Duration(
        milliseconds: json['averageResponseTimeMs'] as int,
      ),
      attemptsByHour: Map<String, int>.from(json['attemptsByHour'] ?? {}),
      attemptsByDay: Map<String, int>.from(json['attemptsByDay'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalOtpsGenerated': totalOtpsGenerated,
      'totalOtpsVerified': totalOtpsVerified,
      'totalOtpsExpired': totalOtpsExpired,
      'totalOtpsBlocked': totalOtpsBlocked,
      'totalFailedAttempts': totalFailedAttempts,
      'successRate': successRate,
      'averageResponseTimeMs': averageResponseTime.inMilliseconds,
      'attemptsByHour': attemptsByHour,
      'attemptsByDay': attemptsByDay,
    };
  }

  /// Get total attempts
  int get totalAttempts {
    return totalOtpsVerified + totalFailedAttempts;
  }

  /// Get failure rate
  double get failureRate {
    return 1.0 - successRate;
  }

  /// Get average attempts per OTP
  double get averageAttemptsPerOtp {
    if (totalOtpsGenerated == 0) return 0.0;
    return totalAttempts / totalOtpsGenerated;
  }

  /// Get most active hour
  String? get mostActiveHour {
    if (attemptsByHour.isEmpty) return null;
    return attemptsByHour.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  /// Get most active day
  String? get mostActiveDay {
    if (attemptsByDay.isEmpty) return null;
    return attemptsByDay.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }
}

// Mock OTP configuration for testing
class MockOtpConfig {
  final bool enableMockMode;
  final bool enableDebugLogging;
  final bool enableStatistics;
  final Duration defaultExpiryTime;
  final int defaultMaxAttempts;
  final List<String> testPhoneNumbers;
  final List<String> testOtpCodes;
  final Map<String, String> phoneToOtpMapping;
  final bool enableRandomDelays;
  final Duration minDelay;
  final Duration maxDelay;
  final double errorRate;
  final List<String> errorTypes;

  const MockOtpConfig({
    this.enableMockMode = true,
    this.enableDebugLogging = true,
    this.enableStatistics = true,
    this.defaultExpiryTime = const Duration(minutes: 5),
    this.defaultMaxAttempts = 3,
    this.testPhoneNumbers = const [],
    this.testOtpCodes = const [],
    this.phoneToOtpMapping = const {},
    this.enableRandomDelays = true,
    this.minDelay = const Duration(milliseconds: 100),
    this.maxDelay = const Duration(seconds: 2),
    this.errorRate = 0.0,
    this.errorTypes = const [],
  });

  factory MockOtpConfig.fromJson(Map<String, dynamic> json) {
    return MockOtpConfig(
      enableMockMode: json['enableMockMode'] as bool? ?? true,
      enableDebugLogging: json['enableDebugLogging'] as bool? ?? true,
      enableStatistics: json['enableStatistics'] as bool? ?? true,
      defaultExpiryTime: Duration(
        minutes: json['defaultExpiryTimeMinutes'] as int? ?? 5,
      ),
      defaultMaxAttempts: json['defaultMaxAttempts'] as int? ?? 3,
      testPhoneNumbers: List<String>.from(json['testPhoneNumbers'] ?? []),
      testOtpCodes: List<String>.from(json['testOtpCodes'] ?? []),
      phoneToOtpMapping: Map<String, String>.from(json['phoneToOtpMapping'] ?? {}),
      enableRandomDelays: json['enableRandomDelays'] as bool? ?? true,
      minDelay: Duration(
        milliseconds: json['minDelayMs'] as int? ?? 100,
      ),
      maxDelay: Duration(
        seconds: json['maxDelaySeconds'] as int? ?? 2,
      ),
      errorRate: json['errorRate'] as double? ?? 0.0,
      errorTypes: List<String>.from(json['errorTypes'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'enableMockMode': enableMockMode,
      'enableDebugLogging': enableDebugLogging,
      'enableStatistics': enableStatistics,
      'defaultExpiryTimeMinutes': defaultExpiryTime.inMinutes,
      'defaultMaxAttempts': defaultMaxAttempts,
      'testPhoneNumbers': testPhoneNumbers,
      'testOtpCodes': testOtpCodes,
      'phoneToOtpMapping': phoneToOtpMapping,
      'enableRandomDelays': enableRandomDelays,
      'minDelayMs': minDelay.inMilliseconds,
      'maxDelaySeconds': maxDelay.inSeconds,
      'errorRate': errorRate,
      'errorTypes': errorTypes,
    };
  }

  /// Check if phone number is a test number
  bool isTestPhoneNumber(String phoneNumber) {
    return testPhoneNumbers.contains(phoneNumber);
  }

  /// Get OTP for test phone number
  String? getOtpForPhone(String phoneNumber) {
    return phoneToOtpMapping[phoneNumber];
  }

  /// Check if mock mode is enabled
  bool get isMockModeEnabled {
    return enableMockMode;
  }

  /// Check if debug logging is enabled
  bool get isDebugLoggingEnabled {
    return enableDebugLogging;
  }

  /// Check if statistics are enabled
  bool get areStatisticsEnabled {
    return enableStatistics;
  }
}
