import '../../data/models/location_model.dart';

abstract class SosService {
  Future<bool> activateSos({
    required LocationModel location,
    String? reason,
    List<String>? contactIds,
  });
  Future<bool> deactivateSos();
  Future<bool> sendEmergencyAlert({
    required String message,
    required List<String> contactIds,
    LocationModel? location,
  });
  Future<bool> makeEmergencyCall(String phoneNumber);
  Future<void> endEmergencyCall();
  Future<bool> startFakeCall({
    required String callerName,
    required String callerNumber,
    Duration delay,
  });
  Future<void> endFakeCall();
  Future<void> updateSosLocation(LocationModel newLocation);
  Future<Map<String, dynamic>?> getActiveSosSession();
  Future<List<Map<String, dynamic>>> getSosHistory();
}

class SosServiceImpl implements SosService {
  Map<String, dynamic>? _activeSosSession;
  bool _isEmergencyCallActive = false;
  bool _isFakeCallActive = false;

  @override
  Future<bool> activateSos({
    required LocationModel location,
    String? reason,
    List<String>? contactIds,
  }) async {
    try {
      // Check if SOS is already active
      if (_activeSosSession != null) {
        throw Exception('SOS is already active');
      }

      // Create SOS session
      _activeSosSession = {
        'id': _generateSosId(),
        'location': location.toJson(),
        'reason': reason,
        'contactIds': contactIds ?? [],
        'startTime': DateTime.now().toIso8601String(),
        'status': 'active',
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      };

      // Send emergency alerts to contacts
      if (contactIds != null && contactIds.isNotEmpty) {
        await _sendEmergencyAlerts(contactIds, location, reason);
      }

      // Log SOS activation
      _logSosEvent('activated', location, reason);

      return true;
    } catch (e) {
      throw Exception('Failed to activate SOS: $e');
    }
  }

  @override
  Future<bool> deactivateSos() async {
    try {
      if (_activeSosSession == null) {
        throw Exception('No active SOS session');
      }

      // Update session status
      _activeSosSession!['status'] = 'deactivated';
      _activeSosSession!['endTime'] = DateTime.now().toIso8601String();
      _activeSosSession!['updatedAt'] = DateTime.now().toIso8601String();

      // Log SOS deactivation
      final location = LocationModel.fromJson(_activeSosSession!['location']);
      _logSosEvent('deactivated', location, _activeSosSession!['reason']);

      // Clear active session
      _activeSosSession = null;

      return true;
    } catch (e) {
      throw Exception('Failed to deactivate SOS: $e');
    }
  }

  @override
  Future<bool> sendEmergencyAlert({
    required String message,
    required List<String> contactIds,
    LocationModel? location,
  }) async {
    try {
      // This would typically send alerts through various channels:
      // - SMS
      // - Push notifications
      // - Email
      // - In-app notifications

      for (final contactId in contactIds) {
        await _sendAlertToContact(contactId, message, location);
      }

      // Log emergency alert
      _logEmergencyAlert(message, contactIds, location);

      return true;
    } catch (e) {
      throw Exception('Failed to send emergency alert: $e');
    }
  }

  @override
  Future<bool> makeEmergencyCall(String phoneNumber) async {
    try {
      if (_isEmergencyCallActive) {
        throw Exception('Emergency call is already active');
      }

      // This would typically use the device's phone capabilities
      // For now, simulate the call
      _isEmergencyCallActive = true;

      // Log emergency call
      _logEmergencyCall(phoneNumber);

      return true;
    } catch (e) {
      throw Exception('Failed to make emergency call: $e');
    }
  }

  @override
  Future<void> endEmergencyCall() async {
    try {
      if (!_isEmergencyCallActive) return;

      _isEmergencyCallActive = false;

      // Log call end
      _logEmergencyCallEnd();
    } catch (e) {
      throw Exception('Failed to end emergency call: $e');
    }
  }

  @override
  Future<bool> startFakeCall({
    required String callerName,
    required String callerNumber,
    Duration delay,
  }) async {
    try {
      if (_isFakeCallActive) {
        throw Exception('Fake call is already active');
      }

      // Schedule fake call after delay
      Future.delayed(delay, () async {
        await _simulateFakeCall(callerName, callerNumber);
      });

      _isFakeCallActive = true;

      // Log fake call start
      _logFakeCall('started', callerName, callerNumber);

      return true;
    } catch (e) {
      throw Exception('Failed to start fake call: $e');
    }
  }

  @override
  Future<void> endFakeCall() async {
    try {
      if (!_isFakeCallActive) return;

      _isFakeCallActive = false;

      // Log fake call end
      _logFakeCall('ended', '', '');
    } catch (e) {
      throw Exception('Failed to end fake call: $e');
    }
  }

  @override
  Future<void> updateSosLocation(LocationModel newLocation) async {
    try {
      if (_activeSosSession == null) {
        throw Exception('No active SOS session');
      }

      // Update location in active session
      _activeSosSession!['location'] = newLocation.toJson();
      _activeSosSession!['updatedAt'] = DateTime.now().toIso8601String();

      // Log location update
      _logSosLocationUpdate(newLocation);
    } catch (e) {
      throw Exception('Failed to update SOS location: $e');
    }
  }

  @override
  Future<Map<String, dynamic>?> getActiveSosSession() async {
    return _activeSosSession;
  }

  @override
  Future<List<Map<String, dynamic>>> getSosHistory() async {
    try {
      // This would typically fetch from a database or backend
      // For now, return mock data
      return _getMockSosHistory();
    } catch (e) {
      throw Exception('Failed to get SOS history: $e');
    }
  }

  // Private helper methods
  String _generateSosId() {
    return 'sos_${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> _sendEmergencyAlerts(List<String> contactIds, LocationModel location, String? reason) async {
    // This would send alerts to emergency contacts
    // For now, just log the action
    print('Sending emergency alerts to ${contactIds.length} contacts');
    print('Location: ${location.latitude}, ${location.longitude}');
    if (reason != null) {
      print('Reason: $reason');
    }
  }

  Future<void> _sendAlertToContact(String contactId, String message, LocationModel? location) async {
    // This would send an alert to a specific contact
    // For now, just log the action
    print('Sending alert to contact $contactId: $message');
    if (location != null) {
      print('Location: ${location.latitude}, ${location.longitude}');
    }
  }

  Future<void> _simulateFakeCall(String callerName, String callerNumber) async {
    // This would simulate an incoming call
    // For now, just log the action
    print('Incoming call from $callerName ($callerNumber)');
  }

  void _logSosEvent(String event, LocationModel location, String? reason) {
    // This would log SOS events for analytics and debugging
    print('SOS $event at ${location.latitude}, ${location.longitude}');
    if (reason != null) {
      print('Reason: $reason');
    }
  }

  void _logEmergencyAlert(String message, List<String> contactIds, LocationModel? location) {
    // This would log emergency alerts
    print('Emergency alert sent: $message');
    print('To contacts: ${contactIds.join(', ')}');
    if (location != null) {
      print('Location: ${location.latitude}, ${location.longitude}');
    }
  }

  void _logEmergencyCall(String phoneNumber) {
    // This would log emergency calls
    print('Emergency call made to: $phoneNumber');
  }

  void _logEmergencyCallEnd() {
    // This would log emergency call end
    print('Emergency call ended');
  }

  void _logFakeCall(String event, String callerName, String callerNumber) {
    // This would log fake call events
    print('Fake call $event');
    if (callerName.isNotEmpty) {
      print('Caller: $callerName ($callerNumber)');
    }
  }

  void _logSosLocationUpdate(LocationModel newLocation) {
    // This would log SOS location updates
    print('SOS location updated to: ${newLocation.latitude}, ${newLocation.longitude}');
  }

  List<Map<String, dynamic>> _getMockSosHistory() {
    // Mock SOS history data
    return [
      {
        'id': 'sos_1',
        'location': {
          'latitude': 37.7749,
          'longitude': -122.4194,
        },
        'reason': 'Feeling unsafe',
        'startTime': DateTime.now().subtract(Duration(hours: 2)).toIso8601String(),
        'endTime': DateTime.now().subtract(Duration(hours: 1)).toIso8601String(),
        'status': 'completed',
        'contactIds': ['contact_1', 'contact_2'],
      },
      {
        'id': 'sos_2',
        'location': {
          'latitude': 37.7849,
          'longitude': -122.4094,
        },
        'reason': 'Lost in unfamiliar area',
        'startTime': DateTime.now().subtract(Duration(days: 1)).toIso8601String(),
        'endTime': DateTime.now().subtract(Duration(hours: 23)).toIso8601String(),
        'status': 'completed',
        'contactIds': ['contact_1'],
      },
    ];
  }
}
