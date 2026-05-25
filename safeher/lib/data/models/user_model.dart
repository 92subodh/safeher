import 'package:flutter/foundation.dart';

/// User model for SafeHer app
class UserModel {
  final String id;
  final String phoneNumber;
  final String name;
  final String email;
  final String profilePicture;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime updatedAt;
  final UserStatus userStatus;
  final List<EmergencyContact> emergencyContacts;
  final UserPreferences preferences;
  final UserSafetySettings safetySettings;

  const UserModel({
    required this.id,
    required this.phoneNumber,
    required this.name,
    required this.email,
    required this.profilePicture,
    required this.isVerified,
    required this.createdAt,
    required this.updatedAt,
    required this.userStatus,
    required this.emergencyContacts,
    required this.preferences,
    required this.safetySettings,
  });

  /// Create a copy of the user with updated fields
  UserModel copyWith({
    String? id,
    String? phoneNumber,
    String? name,
    String? email,
    String? profilePicture,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    UserStatus? userStatus,
    List<EmergencyContact>? emergencyContacts,
    UserPreferences? preferences,
    UserSafetySettings? safetySettings,
  }) {
    return UserModel(
      id: id ?? this.id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      email: email ?? this.email,
      profilePicture: profilePicture ?? this.profilePicture,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userStatus: userStatus ?? this.userStatus,
      emergencyContacts: emergencyContacts ?? this.emergencyContacts,
      preferences: preferences ?? this.preferences,
      safetySettings: safetySettings ?? this.safetySettings,
    );
  }

  /// Convert user to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phoneNumber': phoneNumber,
      'name': name,
      'email': email,
      'profilePicture': profilePicture,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'userStatus': userStatus.toString().split('.').last,
      'emergencyContacts': emergencyContacts.map((e) => e.toJson()).toList(),
      'preferences': preferences.toJson(),
      'safetySettings': safetySettings.toJson(),
    };
  }

  /// Create user from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profilePicture: json['profilePicture'] ?? '',
      isVerified: json['isVerified'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      userStatus: UserStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['userStatus'],
        orElse: () => UserStatus.active,
      ),
      emergencyContacts: (json['emergencyContacts'] as List<dynamic>?)
          ?.map((e) => EmergencyContact.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      preferences: UserPreferences.fromJson(json['preferences'] ?? {}),
      safetySettings: UserSafetySettings.fromJson(json['safetySettings'] ?? {}),
    );
  }

  /// Create an empty user
  factory UserModel.empty() {
    return UserModel(
      id: '',
      phoneNumber: '',
      name: '',
      email: '',
      profilePicture: '',
      isVerified: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      userStatus: UserStatus.inactive,
      emergencyContacts: [],
      preferences: UserPreferences.defaults(),
      safetySettings: UserSafetySettings.defaults(),
    );
  }

  /// Check if user is empty
  bool get isEmpty => id.isEmpty;
  bool get isNotEmpty => !isEmpty;

  /// Get user initials for avatar
  String get initials {
    if (name.isEmpty) return '';
    final names = name.trim().split(' ');
    if (names.length >= 2) {
      return '${names.first[0]}${names.last[0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }

  /// Get display name
  String get displayName {
    if (name.isNotEmpty) return name;
    if (phoneNumber.isNotEmpty) return phoneNumber;
    return 'Unknown User';
  }

  /// Check if user has emergency contacts
  bool get hasEmergencyContacts => emergencyContacts.isNotEmpty;

  /// Get verified emergency contacts
  List<EmergencyContact> get verifiedEmergencyContacts {
    return emergencyContacts.where((contact) => contact.isVerified).toList();
  }

  /// Check if user has profile picture
  bool get hasProfilePicture => profilePicture.isNotEmpty;

  /// Get user age (if birth date is available)
  int? get age {
    // This would be calculated from birth date if available
    return null;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, phoneNumber: $phoneNumber, isVerified: $isVerified)';
  }
}

/// User status enum
enum UserStatus {
  active,
  inactive,
  suspended,
  deleted,
  pending,
}

/// Emergency contact model
class EmergencyContact {
  final String id;
  final String name;
  final String phoneNumber;
  final String relationship;
  final bool isVerified;
  final bool isEmergency;
  final DateTime? lastContacted;
  final DateTime createdAt;
  final DateTime updatedAt;

  const EmergencyContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.relationship,
    required this.isVerified,
    required this.isEmergency,
    this.lastContacted,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create a copy of the contact with updated fields
  EmergencyContact copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    String? relationship,
    bool? isVerified,
    bool? isEmergency,
    DateTime? lastContacted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EmergencyContact(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      relationship: relationship ?? this.relationship,
      isVerified: isVerified ?? this.isVerified,
      isEmergency: isEmergency ?? this.isEmergency,
      lastContacted: lastContacted ?? this.lastContacted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Convert contact to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'relationship': relationship,
      'isVerified': isVerified,
      'isEmergency': isEmergency,
      'lastContacted': lastContacted?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create contact from JSON
  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      relationship: json['relationship'] ?? '',
      isVerified: json['isVerified'] ?? false,
      isEmergency: json['isEmergency'] ?? true,
      lastContacted: json['lastContacted'] != null
          ? DateTime.parse(json['lastContacted'])
          : null,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  /// Create an empty contact
  factory EmergencyContact.empty() {
    return EmergencyContact(
      id: '',
      name: '',
      phoneNumber: '',
      relationship: '',
      isVerified: false,
      isEmergency: true,
      lastContacted: null,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  /// Check if contact is empty
  bool get isEmpty => id.isEmpty;
  bool get isNotEmpty => !isEmpty;

  /// Get display name
  String get displayName {
    if (name.isNotEmpty) return name;
    return phoneNumber;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EmergencyContact && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'EmergencyContact(id: $id, name: $name, phoneNumber: $phoneNumber, relationship: $relationship)';
  }
}

/// User preferences model
class UserPreferences {
  final bool pushNotifications;
  final bool smsNotifications;
  final bool emailNotifications;
  final bool locationTracking;
  final bool autoSOS;
  final bool panicButton;
  final bool emergencyAlerts;
  final bool safetyCheck;
  final String language;
  final String theme;
  final bool biometricAuth;
  final bool pinAuth;
  final Duration safetyCheckInterval;
  final bool quietHours;
  final TimeOfDay quietHoursStart;
  final TimeOfDay quietHoursEnd;

  const UserPreferences({
    required this.pushNotifications,
    required this.smsNotifications,
    required this.emailNotifications,
    required this.locationTracking,
    required this.autoSOS,
    required this.panicButton,
    required this.emergencyAlerts,
    required this.safetyCheck,
    required this.language,
    required this.theme,
    required this.biometricAuth,
    required this.pinAuth,
    required this.safetyCheckInterval,
    required this.quietHours,
    required this.quietHoursStart,
    required this.quietHoursEnd,
  });

  /// Create a copy of preferences with updated fields
  UserPreferences copyWith({
    bool? pushNotifications,
    bool? smsNotifications,
    bool? emailNotifications,
    bool? locationTracking,
    bool? autoSOS,
    bool? panicButton,
    bool? emergencyAlerts,
    bool? safetyCheck,
    String? language,
    String? theme,
    bool? biometricAuth,
    bool? pinAuth,
    Duration? safetyCheckInterval,
    bool? quietHours,
    TimeOfDay? quietHoursStart,
    TimeOfDay? quietHoursEnd,
  }) {
    return UserPreferences(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      smsNotifications: smsNotifications ?? this.smsNotifications,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      locationTracking: locationTracking ?? this.locationTracking,
      autoSOS: autoSOS ?? this.autoSOS,
      panicButton: panicButton ?? this.panicButton,
      emergencyAlerts: emergencyAlerts ?? this.emergencyAlerts,
      safetyCheck: safetyCheck ?? this.safetyCheck,
      language: language ?? this.language,
      theme: theme ?? this.theme,
      biometricAuth: biometricAuth ?? this.biometricAuth,
      pinAuth: pinAuth ?? this.pinAuth,
      safetyCheckInterval: safetyCheckInterval ?? this.safetyCheckInterval,
      quietHours: quietHours ?? this.quietHours,
      quietHoursStart: quietHoursStart ?? this.quietHoursStart,
      quietHoursEnd: quietHoursEnd ?? this.quietHoursEnd,
    );
  }

  /// Convert preferences to JSON
  Map<String, dynamic> toJson() {
    return {
      'pushNotifications': pushNotifications,
      'smsNotifications': smsNotifications,
      'emailNotifications': emailNotifications,
      'locationTracking': locationTracking,
      'autoSOS': autoSOS,
      'panicButton': panicButton,
      'emergencyAlerts': emergencyAlerts,
      'safetyCheck': safetyCheck,
      'language': language,
      'theme': theme,
      'biometricAuth': biometricAuth,
      'pinAuth': pinAuth,
      'safetyCheckInterval': safetyCheckInterval.inMinutes,
      'quietHours': quietHours,
      'quietHoursStart': '${quietHoursStart.hour}:${quietHoursStart.minute}',
      'quietHoursEnd': '${quietHoursEnd.hour}:${quietHoursEnd.minute}',
    };
  }

  /// Create preferences from JSON
  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      pushNotifications: json['pushNotifications'] ?? true,
      smsNotifications: json['smsNotifications'] ?? false,
      emailNotifications: json['emailNotifications'] ?? true,
      locationTracking: json['locationTracking'] ?? true,
      autoSOS: json['autoSOS'] ?? false,
      panicButton: json['panicButton'] ?? true,
      emergencyAlerts: json['emergencyAlerts'] ?? true,
      safetyCheck: json['safetyCheck'] ?? true,
      language: json['language'] ?? 'en',
      theme: json['theme'] ?? 'system',
      biometricAuth: json['biometricAuth'] ?? true,
      pinAuth: json['pinAuth'] ?? true,
      safetyCheckInterval: Duration(minutes: json['safetyCheckInterval'] ?? 240),
      quietHours: json['quietHours'] ?? false,
      quietHoursStart: _parseTime(json['quietHoursStart'] ?? '22:00'),
      quietHoursEnd: _parseTime(json['quietHoursEnd'] ?? '07:00'),
    );
  }

  /// Create default preferences
  factory UserPreferences.defaults() {
    return const UserPreferences(
      pushNotifications: true,
      smsNotifications: false,
      emailNotifications: true,
      locationTracking: true,
      autoSOS: false,
      panicButton: true,
      emergencyAlerts: true,
      safetyCheck: true,
      language: 'en',
      theme: 'system',
      biometricAuth: true,
      pinAuth: true,
      safetyCheckInterval: Duration(hours: 4),
      quietHours: false,
      quietHoursStart: TimeOfDay(hour: 22, minute: 0),
      quietHoursEnd: TimeOfDay(hour: 7, minute: 0),
    );
  }

  /// Parse time string to TimeOfDay
  static TimeOfDay _parseTime(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length == 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);
        return TimeOfDay(hour: hour, minute: minute);
      }
    } catch (e) {
      debugPrint('Error parsing time: $e');
    }
    return const TimeOfDay(hour: 0, minute: 0);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserPreferences &&
        other.pushNotifications == pushNotifications &&
        other.smsNotifications == smsNotifications &&
        other.emailNotifications == emailNotifications &&
        other.locationTracking == locationTracking &&
        other.autoSOS == autoSOS &&
        other.panicButton == panicButton &&
        other.emergencyAlerts == emergencyAlerts &&
        other.safetyCheck == safetyCheck &&
        other.language == language &&
        other.theme == theme &&
        other.biometricAuth == biometricAuth &&
        other.pinAuth == pinAuth &&
        other.safetyCheckInterval == safetyCheckInterval &&
        other.quietHours == quietHours &&
        other.quietHoursStart == quietHoursStart &&
        other.quietHoursEnd == quietHoursEnd;
  }

  @override
  int get hashCode {
    return Object.hash(
      pushNotifications,
      smsNotifications,
      emailNotifications,
      locationTracking,
      autoSOS,
      panicButton,
      emergencyAlerts,
      safetyCheck,
      language,
      theme,
      biometricAuth,
      pinAuth,
      safetyCheckInterval,
      quietHours,
      quietHoursStart,
      quietHoursEnd,
    );
  }

  @override
  String toString() {
    return 'UserPreferences(pushNotifications: $pushNotifications, locationTracking: $locationTracking, autoSOS: $autoSOS)';
  }
}

/// User safety settings model
class UserSafetySettings {
  final bool enableSOS;
  final bool enableFakeCall;
  final bool enableLocationSharing;
  final bool enableEmergencyContacts;
  final bool enableSafetyTips;
  final bool enableGeofencing;
  final bool enableRouteTracking;
  final bool enableEmergencyServices;
  final Duration sosTimeout;
  final int maxEmergencyContacts;
  final double geofenceRadius;
  final bool bypassDoNotDisturb;
  final bool enableVibration;
  final bool enableSound;
  final bool enableFlashlight;

  const UserSafetySettings({
    required this.enableSOS,
    required this.enableFakeCall,
    required this.enableLocationSharing,
    required this.enableEmergencyContacts,
    required this.enableSafetyTips,
    required this.enableGeofencing,
    required this.enableRouteTracking,
    required this.enableEmergencyServices,
    required this.sosTimeout,
    required this.maxEmergencyContacts,
    required this.geofenceRadius,
    required this.bypassDoNotDisturb,
    required this.enableVibration,
    required this.enableSound,
    required this.enableFlashlight,
  });

  /// Create a copy of safety settings with updated fields
  UserSafetySettings copyWith({
    bool? enableSOS,
    bool? enableFakeCall,
    bool? enableLocationSharing,
    bool? enableEmergencyContacts,
    bool? enableSafetyTips,
    bool? enableGeofencing,
    bool? enableRouteTracking,
    bool? enableEmergencyServices,
    Duration? sosTimeout,
    int? maxEmergencyContacts,
    double? geofenceRadius,
    bool? bypassDoNotDisturb,
    bool? enableVibration,
    bool? enableSound,
    bool? enableFlashlight,
  }) {
    return UserSafetySettings(
      enableSOS: enableSOS ?? this.enableSOS,
      enableFakeCall: enableFakeCall ?? this.enableFakeCall,
      enableLocationSharing: enableLocationSharing ?? this.enableLocationSharing,
      enableEmergencyContacts: enableEmergencyContacts ?? this.enableEmergencyContacts,
      enableSafetyTips: enableSafetyTips ?? this.enableSafetyTips,
      enableGeofencing: enableGeofencing ?? this.enableGeofencing,
      enableRouteTracking: enableRouteTracking ?? this.enableRouteTracking,
      enableEmergencyServices: enableEmergencyServices ?? this.enableEmergencyServices,
      sosTimeout: sosTimeout ?? this.sosTimeout,
      maxEmergencyContacts: maxEmergencyContacts ?? this.maxEmergencyContacts,
      geofenceRadius: geofenceRadius ?? this.geofenceRadius,
      bypassDoNotDisturb: bypassDoNotDisturb ?? this.bypassDoNotDisturb,
      enableVibration: enableVibration ?? this.enableVibration,
      enableSound: enableSound ?? this.enableSound,
      enableFlashlight: enableFlashlight ?? this.enableFlashlight,
    );
  }

  /// Convert safety settings to JSON
  Map<String, dynamic> toJson() {
    return {
      'enableSOS': enableSOS,
      'enableFakeCall': enableFakeCall,
      'enableLocationSharing': enableLocationSharing,
      'enableEmergencyContacts': enableEmergencyContacts,
      'enableSafetyTips': enableSafetyTips,
      'enableGeofencing': enableGeofencing,
      'enableRouteTracking': enableRouteTracking,
      'enableEmergencyServices': enableEmergencyServices,
      'sosTimeout': sosTimeout.inMinutes,
      'maxEmergencyContacts': maxEmergencyContacts,
      'geofenceRadius': geofenceRadius,
      'bypassDoNotDisturb': bypassDoNotDisturb,
      'enableVibration': enableVibration,
      'enableSound': enableSound,
      'enableFlashlight': enableFlashlight,
    };
  }

  /// Create safety settings from JSON
  factory UserSafetySettings.fromJson(Map<String, dynamic> json) {
    return UserSafetySettings(
      enableSOS: json['enableSOS'] ?? true,
      enableFakeCall: json['enableFakeCall'] ?? true,
      enableLocationSharing: json['enableLocationSharing'] ?? true,
      enableEmergencyContacts: json['enableEmergencyContacts'] ?? true,
      enableSafetyTips: json['enableSafetyTips'] ?? true,
      enableGeofencing: json['enableGeofencing'] ?? false,
      enableRouteTracking: json['enableRouteTracking'] ?? false,
      enableEmergencyServices: json['enableEmergencyServices'] ?? true,
      sosTimeout: Duration(minutes: json['sosTimeout'] ?? 5),
      maxEmergencyContacts: json['maxEmergencyContacts'] ?? 5,
      geofenceRadius: (json['geofenceRadius'] ?? 100.0).toDouble(),
      bypassDoNotDisturb: json['bypassDoNotDisturb'] ?? true,
      enableVibration: json['enableVibration'] ?? true,
      enableSound: json['enableSound'] ?? true,
      enableFlashlight: json['enableFlashlight'] ?? false,
    );
  }

  /// Create default safety settings
  factory UserSafetySettings.defaults() {
    return const UserSafetySettings(
      enableSOS: true,
      enableFakeCall: true,
      enableLocationSharing: true,
      enableEmergencyContacts: true,
      enableSafetyTips: true,
      enableGeofencing: false,
      enableRouteTracking: false,
      enableEmergencyServices: true,
      sosTimeout: Duration(minutes: 5),
      maxEmergencyContacts: 5,
      geofenceRadius: 100.0,
      bypassDoNotDisturb: true,
      enableVibration: true,
      enableSound: true,
      enableFlashlight: false,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserSafetySettings &&
        other.enableSOS == enableSOS &&
        other.enableFakeCall == enableFakeCall &&
        other.enableLocationSharing == enableLocationSharing &&
        other.enableEmergencyContacts == enableEmergencyContacts &&
        other.enableSafetyTips == enableSafetyTips &&
        other.enableGeofencing == enableGeofencing &&
        other.enableRouteTracking == enableRouteTracking &&
        other.enableEmergencyServices == enableEmergencyServices &&
        other.sosTimeout == sosTimeout &&
        other.maxEmergencyContacts == maxEmergencyContacts &&
        other.geofenceRadius == geofenceRadius &&
        other.bypassDoNotDisturb == bypassDoNotDisturb &&
        other.enableVibration == enableVibration &&
        other.enableSound == enableSound &&
        other.enableFlashlight == enableFlashlight;
  }

  @override
  int get hashCode {
    return Object.hash(
      enableSOS,
      enableFakeCall,
      enableLocationSharing,
      enableEmergencyContacts,
      enableSafetyTips,
      enableGeofencing,
      enableRouteTracking,
      enableEmergencyServices,
      sosTimeout,
      maxEmergencyContacts,
      geofenceRadius,
      bypassDoNotDisturb,
      enableVibration,
      enableSound,
      enableFlashlight,
    );
  }

  @override
  String toString() {
    return 'UserSafetySettings(enableSOS: $enableSOS, enableFakeCall: $enableFakeCall, enableLocationSharing: $enableLocationSharing)';
  }
}
