import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../data/models/location_model.dart';

/// Utility class for location-related operations
class LocationHelper {
  static const double _earthRadius = 6371000; // Earth's radius in meters
  
  /// Check if location services are enabled
  static Future<bool> isLocationServiceEnabled() async {
    try {
      return await Geolocator.isLocationServiceEnabled();
    } catch (e) {
      debugPrint('Error checking location service: $e');
      return false;
    }
  }
  
  /// Check if location permission is granted
  static Future<bool> hasLocationPermission() async {
    try {
      final status = await Permission.location.status;
      return status.isGranted;
    } catch (e) {
      debugPrint('Error checking location permission: $e');
      return false;
    }
  }
  
  /// Request location permission
  static Future<bool> requestLocationPermission() async {
    try {
      final status = await Permission.location.request();
      return status.isGranted;
    } catch (e) {
      debugPrint('Error requesting location permission: $e');
      return false;
    }
  }
  
  /// Get current position
  static Future<LocationModel?> getCurrentPosition() async {
    try {
      // Check permission first
      if (!await hasLocationPermission()) {
        throw Exception('Location permission not granted');
      }
      
      // Check if location services are enabled
      if (!await isLocationServiceEnabled()) {
        throw Exception('Location services are disabled');
      }
      
      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      );
      
      return LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        altitude: position.altitude,
        speed: position.speed,
        heading: position.heading,
        timestamp: position.timestamp ?? DateTime.now(),
        address: null, // Will be fetched separately if needed
      );
    } catch (e) {
      debugPrint('Error getting current position: $e');
      return null;
    }
  }
  
  /// Get last known position
  static Future<LocationModel?> getLastKnownPosition() async {
    try {
      final position = await Geolocator.getLastKnownPosition();
      if (position == null) return null;
      
      return LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        altitude: position.altitude,
        speed: position.speed,
        heading: position.heading,
        timestamp: position.timestamp ?? DateTime.now(),
        address: null,
      );
    } catch (e) {
      debugPrint('Error getting last known position: $e');
      return null;
    }
  }
  
  /// Calculate distance between two locations using Haversine formula
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    try {
      final dLat = _degreesToRadians(lat2 - lat1);
      final dLon = _degreesToRadians(lon2 - lon1);
      
      final a = sin(dLat / 2) * sin(dLat / 2) +
          cos(_degreesToRadians(lat1)) *
              cos(_degreesToRadians(lat2)) *
              sin(dLon / 2) *
              sin(dLon / 2);
      
      final c = 2 * atan2(sqrt(a), sqrt(1 - a));
      
      return _earthRadius * c;
    } catch (e) {
      debugPrint('Error calculating distance: $e');
      return 0.0;
    }
  }
  
  /// Calculate distance between two LocationModel objects
  static double calculateDistanceBetween(LocationModel loc1, LocationModel loc2) {
    return calculateDistance(
      loc1.latitude,
      loc1.longitude,
      loc2.latitude,
      loc2.longitude,
    );
  }
  
  /// Get address from coordinates using reverse geocoding
  static Future<String?> getAddressFromCoordinates(double lat, double lng) async {
    try {
      final placemarks = await Geolocator.reverseGeocodeCoordinates(
        LocationCoordinates(latitude: lat, longitude: lng),
      );
      
      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        final address = <String>[];
        
        if (placemark.street != null && placemark.street!.isNotEmpty) {
          address.add(placemark.street!);
        }
        if (placemark.subLocality != null && placemark.subLocality!.isNotEmpty) {
          address.add(placemark.subLocality!);
        }
        if (placemark.locality != null && placemark.locality!.isNotEmpty) {
          address.add(placemark.locality!);
        }
        if (placemark.administrativeArea != null && placemark.administrativeArea!.isNotEmpty) {
          address.add(placemark.administrativeArea!);
        }
        if (placemark.country != null && placemark.country!.isNotEmpty) {
          address.add(placemark.country!);
        }
        
        return address.join(', ');
      }
      
      return null;
    } catch (e) {
      debugPrint('Error getting address from coordinates: $e');
      return null;
    }
  }
  
  /// Get coordinates from address using geocoding
  static Future<LocationModel?> getCoordinatesFromAddress(String address) async {
    try {
      final locations = await Geolocator.geocodeAddress(address);
      
      if (locations.isNotEmpty) {
        final location = locations.first;
        return LocationModel(
          latitude: location.latitude,
          longitude: location.longitude,
          accuracy: 0.0,
          altitude: 0.0,
          speed: 0.0,
          heading: 0.0,
          timestamp: DateTime.now(),
          address: address,
        );
      }
      
      return null;
    } catch (e) {
      debugPrint('Error getting coordinates from address: $e');
      return null;
    }
  }
  
  /// Check if a location is within a certain radius of another location
  static bool isWithinRadius(
    LocationModel center,
    LocationModel location,
    double radiusInMeters,
  ) {
    final distance = calculateDistanceBetween(center, location);
    return distance <= radiusInMeters;
  }
  
  /// Get bearing between two locations
  static double getBearing(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    try {
      final dLat = _degreesToRadians(lat2 - lat1);
      final dLon = _degreesToRadians(lon2 - lon1);
      
      final y = sin(dLon) * cos(_degreesToRadians(lat2));
      final x = cos(_degreesToRadians(lat1)) * sin(_degreesToRadians(lat2)) -
          sin(_degreesToRadians(lat1)) * cos(_degreesToRadians(lat2)) * cos(dLon);
      
      final bearing = atan2(y, x);
      return _radiansToDegrees(bearing);
    } catch (e) {
      debugPrint('Error calculating bearing: $e');
      return 0.0;
    }
  }
  
  /// Format distance for display
  static String formatDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.round()} m';
    } else {
      final km = distanceInMeters / 1000;
      return '${km.toStringAsFixed(1)} km';
    }
  }
  
  /// Format duration for display
  static String formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }
  
  /// Get estimated travel time based on distance and average speed
  static Duration getEstimatedTravelTime(
    double distanceInMeters,
    double averageSpeedInMps, // meters per second
  ) {
    try {
      final timeInSeconds = distanceInMeters / averageSpeedInMps;
      return Duration(seconds: timeInSeconds.round());
    } catch (e) {
      debugPrint('Error calculating travel time: $e');
      return Duration.zero;
    }
  }
  
  /// Check if location is recent (within specified time)
  static bool isLocationRecent(LocationModel location, Duration maxAge) {
    final now = DateTime.now();
    final age = now.difference(location.timestamp);
    return age <= maxAge;
  }
  
  /// Get location accuracy description
  static String getAccuracyDescription(double accuracyInMeters) {
    if (accuracyInMeters < 5) {
      return 'Excellent';
    } else if (accuracyInMeters < 10) {
      return 'Good';
    } else if (accuracyInMeters < 20) {
      return 'Fair';
    } else if (accuracyInMeters < 50) {
      return 'Poor';
    } else {
      return 'Very Poor';
    }
  }
  
  /// Validate coordinates
  static bool isValidCoordinates(double latitude, double longitude) {
    return latitude >= -90 && latitude <= 90 &&
           longitude >= -180 && longitude <= 180;
  }
  
  /// Validate location model
  static bool isValidLocation(LocationModel location) {
    return isValidCoordinates(location.latitude, location.longitude) &&
           location.timestamp.isBefore(DateTime.now().add(Duration(seconds: 1)));
  }
  
  /// Get location status based on accuracy and recency
  static String getLocationStatus(LocationModel location) {
    if (!isValidLocation(location)) {
      return 'Invalid';
    }
    
    final isRecent = isLocationRecent(location, Duration(minutes: 5));
    final accuracy = getAccuracyDescription(location.accuracy);
    
    if (!isRecent) {
      return 'Outdated';
    }
    
    if (accuracy == 'Excellent' || accuracy == 'Good') {
      return 'Reliable';
    } else if (accuracy == 'Fair') {
      return 'Moderate';
    } else {
      return 'Unreliable';
    }
  }
  
  /// Convert degrees to radians
  static double _degreesToRadians(double degrees) {
    return degrees * (pi / 180);
  }
  
  /// Convert radians to degrees
  static double _radiansToDegrees(double radians) {
    return radians * (180 / pi);
  }
  
  /// Get location permission status description
  static String getPermissionStatusDescription(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return 'Location access granted';
      case PermissionStatus.denied:
        return 'Location access denied';
      case PermissionStatus.restricted:
        return 'Location access restricted';
      case PermissionStatus.limited:
        return 'Location access limited';
      case PermissionStatus.permanentlyDenied:
        return 'Location access permanently denied';
      default:
        return 'Location access unknown';
    }
  }
  
  /// Get location service status description
  static String getServiceStatusDescription(bool isEnabled) {
    return isEnabled ? 'Location services enabled' : 'Location services disabled';
  }
  
  /// Get location accuracy level
  static LocationAccuracy getLocationAccuracyLevel(String level) {
    switch (level.toLowerCase()) {
      case 'lowest':
        return LocationAccuracy.lowest;
      case 'low':
        return LocationAccuracy.low;
      case 'medium':
        return LocationAccuracy.medium;
      case 'high':
        return LocationAccuracy.high;
      case 'best':
        return LocationAccuracy.best;
      case 'bestForNavigation':
        return LocationAccuracy.bestForNavigation;
      default:
        return LocationAccuracy.medium;
    }
  }
}
