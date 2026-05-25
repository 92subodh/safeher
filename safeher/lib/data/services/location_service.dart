import 'dart:async';
import '../../data/models/location_model.dart';
import '../../core/utils/location_helper.dart';

abstract class LocationService {
  Future<void> startLocationTracking();
  Future<void> stopLocationTracking();
  Future<LocationModel?> getCurrentLocation();
  Future<bool> startLocationSharing(LocationModel location, List<String> contactIds, Duration duration);
  Future<bool> stopLocationSharing(String sessionId);
  Future<List<NearbyPlaceModel>> getNearbyPlaces(LocationModel location);
  Stream<LocationModel> get onLocationChanged;
}

class LocationServiceImpl implements LocationService {
  Timer? _locationTimer;
  final StreamController<LocationModel> _locationController = StreamController<LocationModel>.broadcast();
  LocationModel? _currentLocation;
  bool _isTracking = false;

  @override
  Stream<LocationModel> get onLocationChanged => _locationController.stream;

  @override
  Future<void> startLocationTracking() async {
    if (_isTracking) return;

    try {
      // Check location permission
      final hasPermission = await LocationHelper.hasLocationPermission();
      if (!hasPermission) {
        throw Exception('Location permission not granted');
      }

      // Check if location services are enabled
      final isEnabled = await LocationHelper.isLocationServiceEnabled();
      if (!isEnabled) {
        throw Exception('Location services are disabled');
      }

      _isTracking = true;

      // Start periodic location updates
      _locationTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
        try {
          final location = await LocationHelper.getCurrentPosition();
          if (location != null) {
            _currentLocation = location;
            _locationController.add(location);
          }
        } catch (e) {
          print('Error getting location: $e');
        }
      });

      // Get initial location
      final initialLocation = await LocationHelper.getCurrentPosition();
      if (initialLocation != null) {
        _currentLocation = initialLocation;
        _locationController.add(initialLocation);
      }
    } catch (e) {
      _isTracking = false;
      throw Exception('Failed to start location tracking: $e');
    }
  }

  @override
  Future<void> stopLocationTracking() async {
    if (!_isTracking) return;

    _locationTimer?.cancel();
    _locationTimer = null;
    _isTracking = false;
  }

  @override
  Future<LocationModel?> getCurrentLocation() async {
    try {
      final location = await LocationHelper.getCurrentPosition();
      if (location != null) {
        _currentLocation = location;
      }
      return location;
    } catch (e) {
      throw Exception('Failed to get current location: $e');
    }
  }

  @override
  Future<bool> startLocationSharing(LocationModel location, List<String> contactIds, Duration duration) async {
    try {
      // Create location sharing session
      final session = LocationSharingModel(
        id: _generateSessionId(),
        location: location,
        contactIds: contactIds,
        startTime: DateTime.now(),
        endTime: DateTime.now().add(duration),
        status: LocationSharingStatus.active,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Store session (this would typically be in a database or backend)
      await _storeLocationSharingSession(session);

      // Start sharing location updates
      _startLocationSharingUpdates(session);

      return true;
    } catch (e) {
      throw Exception('Failed to start location sharing: $e');
    }
  }

  @override
  Future<bool> stopLocationSharing(String sessionId) async {
    try {
      // Stop location sharing updates
      _stopLocationSharingUpdates(sessionId);

      // Update session status
      await _updateLocationSharingSession(sessionId, LocationSharingStatus.stopped);

      return true;
    } catch (e) {
      throw Exception('Failed to stop location sharing: $e');
    }
  }

  @override
  Future<List<NearbyPlaceModel>> getNearbyPlaces(LocationModel location) async {
    try {
      // This would typically call a Places API (Google Places, Foursquare, etc.)
      // For now, return mock data
      return _getMockNearbyPlaces(location);
    } catch (e) {
      throw Exception('Failed to get nearby places: $e');
    }
  }

  // Private helper methods
  String _generateSessionId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  Future<void> _storeLocationSharingSession(LocationSharingModel session) async {
    // This would store the session in a database or backend
    // For now, just print for debugging
    print('Location sharing session created: ${session.id}');
  }

  Future<void> _updateLocationSharingSession(String sessionId, LocationSharingStatus status) async {
    // This would update the session in a database or backend
    // For now, just print for debugging
    print('Location sharing session $sessionId updated to: $status');
  }

  void _startLocationSharingUpdates(LocationSharingModel session) {
    // This would start sending location updates to the specified contacts
    // For now, just print for debugging
    print('Started location sharing updates for session: ${session.id}');
  }

  void _stopLocationSharingUpdates(String sessionId) {
    // This would stop sending location updates
    // For now, just print for debugging
    print('Stopped location sharing updates for session: $sessionId');
  }

  List<NearbyPlaceModel> _getMockNearbyPlaces(LocationModel location) {
    // Mock data for nearby places
    return [
      NearbyPlaceModel(
        id: '1',
        name: 'Police Station',
        type: PlaceType.emergency,
        location: LocationModel(
          latitude: location.latitude + 0.001,
          longitude: location.longitude + 0.001,
          accuracy: 10.0,
          timestamp: DateTime.now(),
        ),
        address: '123 Safety Street',
        phoneNumber: '+1-555-0123',
        rating: 4.5,
        isOpen: true,
        distance: 0.1,
      ),
      NearbyPlaceModel(
        id: '2',
        name: 'Hospital',
        type: PlaceType.emergency,
        location: LocationModel(
          latitude: location.latitude - 0.002,
          longitude: location.longitude + 0.003,
          accuracy: 15.0,
          timestamp: DateTime.now(),
        ),
        address: '456 Health Avenue',
        phoneNumber: '+1-555-0456',
        rating: 4.8,
        isOpen: true,
        distance: 0.3,
      ),
      NearbyPlaceModel(
        id: '3',
        name: 'Shopping Mall',
        type: PlaceType.public,
        location: LocationModel(
          latitude: location.latitude + 0.005,
          longitude: location.longitude - 0.001,
          accuracy: 20.0,
          timestamp: DateTime.now(),
        ),
        address: '789 Commerce Road',
        phoneNumber: '+1-555-0789',
        rating: 4.2,
        isOpen: true,
        distance: 0.5,
      ),
      NearbyPlaceModel(
        id: '4',
        name: 'Gas Station',
        type: PlaceType.public,
        location: LocationModel(
          latitude: location.latitude - 0.003,
          longitude: location.longitude - 0.002,
          accuracy: 12.0,
          timestamp: DateTime.now(),
        ),
        address: '321 Fuel Lane',
        phoneNumber: '+1-555-0321',
        rating: 3.9,
        isOpen: true,
        distance: 0.4,
      ),
    ];
  }

  // Dispose resources
  void dispose() {
    _locationTimer?.cancel();
    _locationController.close();
  }
}
