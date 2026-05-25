import 'package:flutter/foundation.dart';

/// Location model for SafeHer app
class LocationModel {
  final double latitude;
  final double longitude;
  final double accuracy;
  final double altitude;
  final double speed;
  final double heading;
  final DateTime timestamp;
  final String? address;
  final LocationSource source;
  final LocationStatus status;
  final Map<String, dynamic> metadata;

  const LocationModel({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.altitude,
    required this.speed,
    required this.heading,
    required this.timestamp,
    this.address,
    this.source = LocationSource.gps,
    this.status = LocationStatus.valid,
    this.metadata = const {},
  });

  /// Create a copy of the location with updated fields
  LocationModel copyWith({
    double? latitude,
    double? longitude,
    double? accuracy,
    double? altitude,
    double? speed,
    double? heading,
    DateTime? timestamp,
    String? address,
    LocationSource? source,
    LocationStatus? status,
    Map<String, dynamic>? metadata,
  }) {
    return LocationModel(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy ?? this.accuracy,
      altitude: altitude ?? this.altitude,
      speed: speed ?? this.speed,
      heading: heading ?? this.heading,
      timestamp: timestamp ?? this.timestamp,
      address: address ?? this.address,
      source: source ?? this.source,
      status: status ?? this.status,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Convert location to JSON
  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'accuracy': accuracy,
      'altitude': altitude,
      'speed': speed,
      'heading': heading,
      'timestamp': timestamp.toIso8601String(),
      'address': address,
      'source': source.toString().split('.').last,
      'status': status.toString().split('.').last,
      'metadata': metadata,
    };
  }

  /// Create location from JSON
  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      accuracy: (json['accuracy'] ?? 0.0).toDouble(),
      altitude: (json['altitude'] ?? 0.0).toDouble(),
      speed: (json['speed'] ?? 0.0).toDouble(),
      heading: (json['heading'] ?? 0.0).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      address: json['address'],
      source: LocationSource.values.firstWhere(
        (e) => e.toString().split('.').last == json['source'],
        orElse: () => LocationSource.gps,
      ),
      status: LocationStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => LocationStatus.valid,
      ),
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  /// Create an empty location
  factory LocationModel.empty() {
    return const LocationModel(
      latitude: 0.0,
      longitude: 0.0,
      accuracy: 0.0,
      altitude: 0.0,
      speed: 0.0,
      heading: 0.0,
      timestamp: null,
      address: null,
      source: LocationSource.unknown,
      status: LocationStatus.invalid,
      metadata: {},
    );
  }

  /// Check if location is empty
  bool get isEmpty => latitude == 0.0 && longitude == 0.0;
  bool get isNotEmpty => !isEmpty;

  /// Check if location is valid
  bool get isValid {
    return latitude >= -90 && latitude <= 90 &&
           longitude >= -180 && longitude <= 180 &&
           accuracy >= 0 && accuracy <= 1000 &&
           status == LocationStatus.valid;
  }

  /// Check if location is recent (within specified time)
  bool isRecent(Duration maxAge) {
    final now = DateTime.now();
    final age = now.difference(timestamp);
    return age <= maxAge;
  }

  /// Get location accuracy description
  String get accuracyDescription {
    if (accuracy < 5) return 'Excellent';
    if (accuracy < 10) return 'Good';
    if (accuracy < 20) return 'Fair';
    if (accuracy < 50) return 'Poor';
    return 'Very Poor';
  }

  /// Get location status description
  String get statusDescription {
    switch (status) {
      case LocationStatus.valid:
        return 'Valid';
      case LocationStatus.invalid:
        return 'Invalid';
      case LocationStatus.old:
        return 'Outdated';
      case LocationStatus.lowAccuracy:
        return 'Low Accuracy';
      case LocationStatus.error:
        return 'Error';
      default:
        return 'Unknown';
    }
  }

  /// Get formatted coordinates
  String get formattedCoordinates {
    return '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}';
  }

  /// Get formatted address or coordinates
  String get displayAddress {
    if (address != null && address!.isNotEmpty) {
      return address!;
    }
    return formattedCoordinates;
  }

  /// Get location age
  Duration get age {
    return DateTime.now().difference(timestamp);
  }

  /// Get formatted age
  String get formattedAge {
    final age = this.age;
    if (age.inMinutes < 1) {
      return 'Just now';
    } else if (age.inHours < 1) {
      return '${age.inMinutes}m ago';
    } else if (age.inDays < 1) {
      return '${age.inHours}h ago';
    } else {
      return '${age.inDays}d ago';
    }
  }

  /// Get speed in km/h
  double get speedKmh => speed * 3.6;

  /// Get formatted speed
  String get formattedSpeed {
    if (speed < 0.1) return 'Stopped';
    return '${speedKmh.toStringAsFixed(1)} km/h';
  }

  /// Get formatted heading
  String get formattedHeading {
    if (heading < 0) return 'Unknown';
    
    final directions = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final index = ((heading + 22.5) / 45).floor() % 8;
    return '${directions[index]} (${heading.toStringAsFixed(0)}°)';
  }

  /// Check if location is stationary
  bool get isStationary => speed < 0.1;

  /// Check if location is moving
  bool get isMoving => speed >= 0.1;

  /// Check if location is indoors (based on accuracy)
  bool get isIndoors => accuracy > 20;

  /// Check if location is outdoors (based on accuracy)
  bool get isOutdoors => accuracy <= 20;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LocationModel &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode {
    return Object.hash(latitude, longitude, timestamp);
  }

  @override
  String toString() {
    return 'LocationModel(lat: $latitude, lng: $longitude, accuracy: ${accuracy}m, timestamp: $timestamp)';
  }
}

/// Location source enum
enum LocationSource {
  gps,
  network,
  passive,
  fused,
  manual,
  unknown,
}

/// Location status enum
enum LocationStatus {
  valid,
  invalid,
  old,
  lowAccuracy,
  error,
}

/// Location sharing model
class LocationSharingModel {
  final String id;
  final LocationModel location;
  final List<String> contactIds;
  final DateTime startTime;
  final DateTime endTime;
  final LocationSharingStatus status;
  final String? message;
  final Map<String, dynamic> metadata;
  final DateTime createdAt;
  final DateTime updatedAt;

  const LocationSharingModel({
    required this.id,
    required this.location,
    required this.contactIds,
    required this.startTime,
    required this.endTime,
    required this.status,
    this.message,
    this.metadata = const {},
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create a copy of the sharing model with updated fields
  LocationSharingModel copyWith({
    String? id,
    LocationModel? location,
    List<String>? contactIds,
    DateTime? startTime,
    DateTime? endTime,
    LocationSharingStatus? status,
    String? message,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LocationSharingModel(
      id: id ?? this.id,
      location: location ?? this.location,
      contactIds: contactIds ?? this.contactIds,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      status: status ?? this.status,
      message: message ?? this.message,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Convert sharing model to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location': location.toJson(),
      'contactIds': contactIds,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'status': status.toString().split('.').last,
      'message': message,
      'metadata': metadata,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create sharing model from JSON
  factory LocationSharingModel.fromJson(Map<String, dynamic> json) {
    return LocationSharingModel(
      id: json['id'] ?? '',
      location: LocationModel.fromJson(json['location'] ?? {}),
      contactIds: List<String>.from(json['contactIds'] ?? []),
      startTime: DateTime.parse(json['startTime'] ?? DateTime.now().toIso8601String()),
      endTime: DateTime.parse(json['endTime'] ?? DateTime.now().toIso8601String()),
      status: LocationSharingStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => LocationSharingStatus.active,
      ),
      message: json['message'],
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  /// Check if sharing is active
  bool get isActive => status == LocationSharingStatus.active;

  /// Check if sharing is expired
  bool get isExpired => DateTime.now().isAfter(endTime);

  /// Check if sharing is pending
  bool get isPending => status == LocationSharingStatus.pending;

  /// Check if sharing is stopped
  bool get isStopped => status == LocationSharingStatus.stopped;

  /// Get remaining time
  Duration get remainingTime {
    final now = DateTime.now();
    if (now.isAfter(endTime)) return Duration.zero;
    return endTime.difference(now);
  }

  /// Get formatted remaining time
  String get formattedRemainingTime {
    final remaining = remainingTime;
    if (remaining.inMinutes < 1) {
      return 'Less than 1 minute';
    } else if (remaining.inHours < 1) {
      return '${remaining.inMinutes} minutes';
    } else {
      return '${remaining.inHours} hours ${remaining.inMinutes % 60} minutes';
    }
  }

  /// Get sharing duration
  Duration get duration => endTime.difference(startTime);

  /// Get formatted duration
  String get formattedDuration {
    final duration = this.duration;
    if (duration.inMinutes < 1) {
      return 'Less than 1 minute';
    } else if (duration.inHours < 1) {
      return '${duration.inMinutes} minutes';
    } else {
      return '${duration.inHours} hours ${duration.inMinutes % 60} minutes';
    }
  }

  /// Get contact count
  int get contactCount => contactIds.length;

  /// Check if sharing has contacts
  bool get hasContacts => contactIds.isNotEmpty;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LocationSharingModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'LocationSharingModel(id: $id, status: $status, contacts: $contactCount, remaining: $formattedRemainingTime)';
  }
}

/// Location sharing status enum
enum LocationSharingStatus {
  pending,
  active,
  stopped,
  expired,
  cancelled,
}

/// Nearby place model
class NearbyPlaceModel {
  final String id;
  final String name;
  final PlaceType type;
  final LocationModel location;
  final String address;
  final String phoneNumber;
  final double rating;
  final bool isOpen;
  final double distance;
  final String? website;
  final String? description;
  final List<String> tags;
  final Map<String, dynamic> metadata;

  const NearbyPlaceModel({
    required this.id,
    required this.name,
    required this.type,
    required this.location,
    required this.address,
    required this.phoneNumber,
    required this.rating,
    required this.isOpen,
    required this.distance,
    this.website,
    this.description,
    this.tags = const [],
    this.metadata = const {},
  });

  /// Create a copy of the place model with updated fields
  NearbyPlaceModel copyWith({
    String? id,
    String? name,
    PlaceType? type,
    LocationModel? location,
    String? address,
    String? phoneNumber,
    double? rating,
    bool? isOpen,
    double? distance,
    String? website,
    String? description,
    List<String>? tags,
    Map<String, dynamic>? metadata,
  }) {
    return NearbyPlaceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      location: location ?? this.location,
      address: address ?? this.address,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      rating: rating ?? this.rating,
      isOpen: isOpen ?? this.isOpen,
      distance: distance ?? this.distance,
      website: website ?? this.website,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Convert place model to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.toString().split('.').last,
      'location': location.toJson(),
      'address': address,
      'phoneNumber': phoneNumber,
      'rating': rating,
      'isOpen': isOpen,
      'distance': distance,
      'website': website,
      'description': description,
      'tags': tags,
      'metadata': metadata,
    };
  }

  /// Create place model from JSON
  factory NearbyPlaceModel.fromJson(Map<String, dynamic> json) {
    return NearbyPlaceModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: PlaceType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => PlaceType.other,
      ),
      location: LocationModel.fromJson(json['location'] ?? {}),
      address: json['address'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      isOpen: json['isOpen'] ?? false,
      distance: (json['distance'] ?? 0.0).toDouble(),
      website: json['website'],
      description: json['description'],
      tags: List<String>.from(json['tags'] ?? []),
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  /// Check if place is emergency service
  bool get isEmergencyService {
    return type == PlaceType.emergency ||
           type == PlaceType.police ||
           type == PlaceType.hospital ||
           type == PlaceType.fireStation;
  }

  /// Check if place is safe zone
  bool get isSafeZone {
    return type == PlaceType.police ||
           type == PlaceType.hospital ||
           type == PlaceType.fireStation ||
           type == PlaceType.bank ||
           type == PlaceType.postOffice;
  }

  /// Get formatted distance
  String get formattedDistance {
    if (distance < 1000) {
      return '${distance.round()} m';
    } else {
      return '${(distance / 1000).toStringAsFixed(1)} km';
    }
  }

  /// Get formatted rating
  String get formattedRating {
    return '${rating.toStringAsFixed(1)}/5.0';
  }

  /// Get status text
  String get statusText {
    if (isOpen) return 'Open';
    return 'Closed';
  }

  /// Get type display name
  String get typeDisplayName {
    switch (type) {
      case PlaceType.emergency:
        return 'Emergency';
      case PlaceType.police:
        return 'Police Station';
      case PlaceType.hospital:
        return 'Hospital';
      case PlaceType.fireStation:
        return 'Fire Station';
      case PlaceType.bank:
        return 'Bank';
      case PlaceType.postOffice:
        return 'Post Office';
      case PlaceType.gasStation:
        return 'Gas Station';
      case PlaceType.restaurant:
        return 'Restaurant';
      case PlaceType.hotel:
        return 'Hotel';
      case PlaceType.shopping:
        return 'Shopping';
      case PlaceType.transport:
        return 'Transport';
      case PlaceType.public:
        return 'Public Place';
      case PlaceType.other:
        return 'Other';
    }
  }

  /// Get type icon
  String get typeIcon {
    switch (type) {
      case PlaceType.emergency:
        return '🚨';
      case PlaceType.police:
        return '👮';
      case PlaceType.hospital:
        return '🏥';
      case PlaceType.fireStation:
        return '🚒';
      case PlaceType.bank:
        return '🏦';
      case PlaceType.postOffice:
        return '📮';
      case PlaceType.gasStation:
        return '⛽';
      case PlaceType.restaurant:
        return '🍽️';
      case PlaceType.hotel:
        return '🏨';
      case PlaceType.shopping:
        return '🛍️';
      case PlaceType.transport:
        return '🚌';
      case PlaceType.public:
        return '🏛️';
      case PlaceType.other:
        return '📍';
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NearbyPlaceModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'NearbyPlaceModel(name: $name, type: $type, distance: $formattedDistance, rating: $formattedRating)';
  }
}

/// Place type enum
enum PlaceType {
  emergency,
  police,
  hospital,
  fireStation,
  bank,
  postOffice,
  gasStation,
  restaurant,
  hotel,
  shopping,
  transport,
  public,
  other,
}
