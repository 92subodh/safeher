import 'package:flutter/material.dart';
import '../../data/models/location_model.dart';
import '../../data/services/location_service.dart';
import '../../core/utils/location_helper.dart';

class LocationProvider extends ChangeNotifier {
  final LocationService _locationService;
  
  LocationProvider(this._locationService);

  // State variables
  LocationModel? _currentLocation;
  LocationModel? _lastKnownLocation;
  List<LocationModel> _locationHistory = [];
  bool _isLocationEnabled = false;
  bool _isLocationPermissionGranted = false;
  bool _isLocationSharing = false;
  bool _isLoading = false;
  String? _error;
  List<NearbyPlaceModel> _nearbyPlaces = [];
  LocationSharingModel? _activeSharingSession;

  // Getters
  LocationModel? get currentLocation => _currentLocation;
  LocationModel? get lastKnownLocation => _lastKnownLocation;
  List<LocationModel> get locationHistory => _locationHistory;
  bool get isLocationEnabled => _isLocationEnabled;
  bool get isLocationPermissionGranted => _isLocationPermissionGranted;
  bool get isLocationSharing => _isLocationSharing;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<NearbyPlaceModel> get nearbyPlaces => _nearbyPlaces;
  LocationSharingModel? get activeSharingSession => _activeSharingSession;

  // Initialize location services
  Future<void> initialize() async {
    _setLoading(true);
    try {
      // Check location services
      _isLocationEnabled = await LocationHelper.isLocationServiceEnabled();
      
      // Check permissions
      _isLocationPermissionGranted = await LocationHelper.hasLocationPermission();
      
      // Get last known location
      if (_isLocationPermissionGranted) {
        _lastKnownLocation = await LocationHelper.getLastKnownPosition();
        if (_lastKnownLocation != null) {
          _currentLocation = _lastKnownLocation;
        }
      }
      
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Request location permission
  Future<bool> requestLocationPermission() async {
    _setLoading(true);
    _error = null;
    
    try {
      final granted = await LocationHelper.requestLocationPermission();
      _isLocationPermissionGranted = granted;
      
      if (granted) {
        await _getCurrentLocation();
      }
      
      notifyListeners();
      return granted;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Get current location
  Future<LocationModel?> getCurrentLocation() async {
    if (!_isLocationPermissionGranted) {
      _error = 'Location permission not granted';
      return null;
    }

    return await _getCurrentLocation();
  }

  // Start location tracking
  Future<void> startLocationTracking() async {
    if (!_isLocationPermissionGranted) {
      _error = 'Location permission not granted';
      return;
    }

    try {
      await _locationService.startLocationTracking();
      // Listen to location updates
      _locationService.onLocationChanged.listen((location) {
        _currentLocation = location;
        _addToHistory(location);
        notifyListeners();
      });
    } catch (e) {
      _error = e.toString();
    }
  }

  // Stop location tracking
  Future<void> stopLocationTracking() async {
    try {
      await _locationService.stopLocationTracking();
    } catch (e) {
      _error = e.toString();
    }
  }

  // Start location sharing
  Future<bool> startLocationSharing(List<String> contactIds, Duration duration) async {
    if (_currentLocation == null) {
      _error = 'Current location not available';
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final session = await _locationService.startLocationSharing(
        _currentLocation!,
        contactIds,
        duration,
      );
      
      if (session != null) {
        _activeSharingSession = session;
        _isLocationSharing = true;
        notifyListeners();
        return true;
      } else {
        _error = 'Failed to start location sharing';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Stop location sharing
  Future<void> stopLocationSharing() async {
    if (_activeSharingSession == null) return;

    try {
      await _locationService.stopLocationSharing(_activeSharingSession!.id);
      _activeSharingSession = null;
      _isLocationSharing = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }

  // Get nearby places
  Future<void> getNearbyPlaces() async {
    if (_currentLocation == null) {
      _error = 'Current location not available';
      return;
    }

    _setLoading(true);
    _error = null;

    try {
      final places = await _locationService.getNearbyPlaces(_currentLocation!);
      _nearbyPlaces = places;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Calculate distance between two locations
  double calculateDistance(LocationModel location1, LocationModel location2) {
    return LocationHelper.calculateDistance(
      location1.latitude,
      location1.longitude,
      location2.latitude,
      location2.longitude,
    );
  }

  // Get address from coordinates
  Future<String?> getAddressFromCoordinates(double lat, double lng) async {
    try {
      return await LocationHelper.getAddressFromCoordinates(lat, lng);
    } catch (e) {
      _error = e.toString();
      return null;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Private methods
  Future<LocationModel?> _getCurrentLocation() async {
    try {
      final location = await LocationHelper.getCurrentPosition();
      if (location != null) {
        _currentLocation = location;
        _addToHistory(location);
        notifyListeners();
      }
      return location;
    } catch (e) {
      _error = e.toString();
      return null;
    }
  }

  void _addToHistory(LocationModel location) {
    _locationHistory.add(location);
    // Keep only last 100 locations
    if (_locationHistory.length > 100) {
      _locationHistory.removeAt(0);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
