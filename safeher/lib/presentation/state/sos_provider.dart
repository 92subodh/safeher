import 'package:flutter/material.dart';
import '../../data/services/sos_service.dart';
import '../../data/models/location_model.dart';

class SosProvider extends ChangeNotifier {
  final SosService _sosService;
  
  SosProvider(this._sosService);

  // State variables
  bool _isSosActive = false;
  bool _isLoading = false;
  String? _error;
  DateTime? _sosStartTime;
  Duration? _sosDuration;
  List<String> _alertedContacts = [];
  LocationModel? _sosLocation;
  String? _sosReason;
  bool _isFakeCallActive = false;
  bool _isEmergencyCallActive = false;

  // Getters
  bool get isSosActive => _isSosActive;
  bool get isLoading => _isLoading;
  String? get error => _error;
  DateTime? get sosStartTime => _sosStartTime;
  Duration? get sosDuration => _sosDuration;
  List<String> get alertedContacts => _alertedContacts;
  LocationModel? get sosLocation => _sosLocation;
  String? get sosReason => _sosReason;
  bool get isFakeCallActive => _isFakeCallActive;
  bool get isEmergencyCallActive => _isEmergencyCallActive;

  // Get SOS duration as formatted string
  String get sosDurationFormatted {
    if (_sosDuration == null) return '';
    
    final minutes = _sosDuration!.inMinutes;
    final seconds = _sosDuration!.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Get SOS status message
  String get sosStatusMessage {
    if (!_isSosActive) return 'SOS is not active';
    
    if (_sosDuration != null) {
      return 'SOS active for ${sosDurationFormatted}';
    }
    
    return 'SOS is active';
  }

  // Initialize SOS provider
  Future<void> initialize() async {
    _setLoading(true);
    try {
      // Check if there's an active SOS session
      final activeSession = await _sosService.getActiveSosSession();
      if (activeSession != null) {
        _activateSosFromSession(activeSession);
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Activate SOS
  Future<bool> activateSos({
    required LocationModel location,
    String? reason,
    List<String>? contactIds,
  }) async {
    if (_isSosActive) {
      _error = 'SOS is already active';
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final success = await _sosService.activateSos(
        location: location,
        reason: reason,
        contactIds: contactIds,
      );

      if (success) {
        _activateSos(location, reason, contactIds ?? []);
        return true;
      } else {
        _error = 'Failed to activate SOS';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Deactivate SOS
  Future<bool> deactivateSos() async {
    if (!_isSosActive) {
      _error = 'SOS is not active';
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final success = await _sosService.deactivateSos();
      
      if (success) {
        _deactivateSos();
        return true;
      } else {
        _error = 'Failed to deactivate SOS';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Send emergency alert
  Future<bool> sendEmergencyAlert({
    required String message,
    required List<String> contactIds,
    LocationModel? location,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      final success = await _sosService.sendEmergencyAlert(
        message: message,
        contactIds: contactIds,
        location: location,
      );

      if (success) {
        _alertedContacts.addAll(contactIds);
        notifyListeners();
        return true;
      } else {
        _error = 'Failed to send emergency alert';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Make emergency call
  Future<bool> makeEmergencyCall(String phoneNumber) async {
    if (_isEmergencyCallActive) {
      _error = 'Emergency call is already active';
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final success = await _sosService.makeEmergencyCall(phoneNumber);
      
      if (success) {
        _isEmergencyCallActive = true;
        notifyListeners();
        return true;
      } else {
        _error = 'Failed to make emergency call';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // End emergency call
  Future<void> endEmergencyCall() async {
    try {
      await _sosService.endEmergencyCall();
      _isEmergencyCallActive = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }

  // Start fake call
  Future<bool> startFakeCall({
    required String callerName,
    required String callerNumber,
    Duration delay = const Duration(seconds: 5),
  }) async {
    if (_isFakeCallActive) {
      _error = 'Fake call is already active';
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final success = await _sosService.startFakeCall(
        callerName: callerName,
        callerNumber: callerNumber,
        delay: delay,
      );

      if (success) {
        _isFakeCallActive = true;
        notifyListeners();
        return true;
      } else {
        _error = 'Failed to start fake call';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // End fake call
  Future<void> endFakeCall() async {
    try {
      await _sosService.endFakeCall();
      _isFakeCallActive = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }

  // Update SOS location
  Future<void> updateSosLocation(LocationModel newLocation) async {
    if (!_isSosActive) return;

    try {
      await _sosService.updateSosLocation(newLocation);
      _sosLocation = newLocation;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }

  // Get SOS history
  Future<List<Map<String, dynamic>>> getSosHistory() async {
    try {
      return await _sosService.getSosHistory();
    } catch (e) {
      _error = e.toString();
      return [];
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Private methods
  void _activateSos(LocationModel location, String? reason, List<String> contactIds) {
    _isSosActive = true;
    _sosStartTime = DateTime.now();
    _sosLocation = location;
    _sosReason = reason;
    _alertedContacts = List.from(contactIds);
    _startSosTimer();
    notifyListeners();
  }

  void _activateSosFromSession(Map<String, dynamic> session) {
    // This would be implemented based on the actual session data structure
    _isSosActive = true;
    _sosStartTime = DateTime.now();
    // Set other properties from session
    notifyListeners();
  }

  void _deactivateSos() {
    _isSosActive = false;
    _sosStartTime = null;
    _sosDuration = null;
    _sosLocation = null;
    _sosReason = null;
    _alertedContacts.clear();
    notifyListeners();
  }

  void _startSosTimer() {
    // Start a timer to track SOS duration
    // This would be implemented with a Timer.periodic
    // For now, we'll just update the duration when requested
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
