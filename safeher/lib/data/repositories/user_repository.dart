import '../models/user_model.dart';

abstract class UserRepository {
  Future<UserModel?> getUserById(String id);
  Future<UserModel?> getUserByPhone(String phoneNumber);
  Future<List<UserModel>> getAllUsers();
  Future<UserModel> createUser(UserModel user);
  Future<bool> updateUser(UserModel user);
  Future<bool> deleteUser(String id);
  Future<bool> addEmergencyContact(String userId, EmergencyContact contact);
  Future<bool> removeEmergencyContact(String userId, String contactId);
  Future<bool> updateUserPreferences(String userId, UserPreferences preferences);
  Future<bool> updateSafetySettings(String userId, UserSafetySettings settings);
  Future<List<UserModel>> searchUsers(String query);
  Future<bool> userExists(String phoneNumber);
}

class UserRepositoryImpl implements UserRepository {
  // This would typically use a database or backend service
  // For now, use in-memory storage for demonstration
  
  final Map<String, UserModel> _users = {};
  final Map<String, UserModel> _usersByPhone = {};

  @override
  Future<UserModel?> getUserById(String id) async {
    try {
      // This would typically query a database
      return _users[id];
    } catch (e) {
      throw Exception('Failed to get user by ID: $e');
    }
  }

  @override
  Future<UserModel?> getUserByPhone(String phoneNumber) async {
    try {
      // This would typically query a database
      return _usersByPhone[phoneNumber];
    } catch (e) {
      throw Exception('Failed to get user by phone: $e');
    }
  }

  @override
  Future<List<UserModel>> getAllUsers() async {
    try {
      // This would typically query a database
      return _users.values.toList();
    } catch (e) {
      throw Exception('Failed to get all users: $e');
    }
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    try {
      // Validate user data
      if (!_isValidUser(user)) {
        throw Exception('Invalid user data');
      }

      // Check if user already exists
      if (await userExists(user.phoneNumber)) {
        throw Exception('User with this phone number already exists');
      }

      // Generate unique ID if not provided
      if (user.id.isEmpty) {
        user = user.copyWith(id: _generateUserId());
      }

      // Set timestamps
      final now = DateTime.now();
      user = user.copyWith(
        createdAt: now,
        updatedAt: now,
      );

      // Store user
      _users[user.id] = user;
      _usersByPhone[user.phoneNumber] = user;

      // This would typically save to database
      await _saveToDatabase(user);

      return user;
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
  Future<bool> updateUser(UserModel user) async {
    try {
      // Validate user data
      if (!_isValidUser(user)) {
        throw Exception('Invalid user data');
      }

      // Check if user exists
      if (!_users.containsKey(user.id)) {
        throw Exception('User not found');
      }

      // Update timestamp
      user = user.copyWith(updatedAt: DateTime.now());

      // Update in memory
      _users[user.id] = user;
      _usersByPhone[user.phoneNumber] = user;

      // This would typically update database
      await _updateInDatabase(user);

      return true;
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<bool> deleteUser(String id) async {
    try {
      // Check if user exists
      if (!_users.containsKey(id)) {
        throw Exception('User not found');
      }

      final user = _users[id]!;

      // Remove from memory
      _users.remove(id);
      _usersByPhone.remove(user.phoneNumber);

      // This would typically delete from database
      await _deleteFromDatabase(id);

      return true;
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  @override
  Future<bool> addEmergencyContact(String userId, EmergencyContact contact) async {
    try {
      final user = _users[userId];
      if (user == null) {
        throw Exception('User not found');
      }

      // Check if contact already exists
      final existingContact = user.emergencyContacts.firstWhere(
        (c) => c.phoneNumber == contact.phoneNumber,
        orElse: () => EmergencyContact.empty(),
      );

      if (existingContact.id.isNotEmpty) {
        throw Exception('Emergency contact already exists');
      }

      // Add contact
      final updatedContacts = List<EmergencyContact>.from(user.emergencyContacts);
      updatedContacts.add(contact);

      // Update user
      final updatedUser = user.copyWith(
        emergencyContacts: updatedContacts,
        updatedAt: DateTime.now(),
      );

      await updateUser(updatedUser);

      return true;
    } catch (e) {
      throw Exception('Failed to add emergency contact: $e');
    }
  }

  @override
  Future<bool> removeEmergencyContact(String userId, String contactId) async {
    try {
      final user = _users[userId];
      if (user == null) {
        throw Exception('User not found');
      }

      // Remove contact
      final updatedContacts = user.emergencyContacts
          .where((c) => c.id != contactId)
          .toList();

      // Update user
      final updatedUser = user.copyWith(
        emergencyContacts: updatedContacts,
        updatedAt: DateTime.now(),
      );

      await updateUser(updatedUser);

      return true;
    } catch (e) {
      throw Exception('Failed to remove emergency contact: $e');
    }
  }

  @override
  Future<bool> updateUserPreferences(String userId, UserPreferences preferences) async {
    try {
      final user = _users[userId];
      if (user == null) {
        throw Exception('User not found');
      }

      // Update user preferences
      final updatedUser = user.copyWith(
        preferences: preferences,
        updatedAt: DateTime.now(),
      );

      await updateUser(updatedUser);

      return true;
    } catch (e) {
      throw Exception('Failed to update user preferences: $e');
    }
  }

  @override
  Future<bool> updateSafetySettings(String userId, UserSafetySettings settings) async {
    try {
      final user = _users[userId];
      if (user == null) {
        throw Exception('User not found');
      }

      // Update safety settings
      final updatedUser = user.copyWith(
        safetySettings: settings,
        updatedAt: DateTime.now(),
      );

      await updateUser(updatedUser);

      return true;
    } catch (e) {
      throw Exception('Failed to update safety settings: $e');
    }
  }

  @override
  Future<List<UserModel>> searchUsers(String query) async {
    try {
      if (query.isEmpty) {
        return [];
      }

      final lowercaseQuery = query.toLowerCase();
      final results = <UserModel>[];

      for (final user in _users.values) {
        if (user.name.toLowerCase().contains(lowercaseQuery) ||
            user.phoneNumber.contains(query) ||
            user.email.toLowerCase().contains(lowercaseQuery)) {
          results.add(user);
        }
      }

      return results;
    } catch (e) {
      throw Exception('Failed to search users: $e');
    }
  }

  @override
  Future<bool> userExists(String phoneNumber) async {
    try {
      return _usersByPhone.containsKey(phoneNumber);
    } catch (e) {
      throw Exception('Failed to check user existence: $e');
    }
  }

  // Private helper methods
  bool _isValidUser(UserModel user) {
    return user.id.isNotEmpty &&
           user.phoneNumber.isNotEmpty &&
           user.name.isNotEmpty;
  }

  String _generateUserId() {
    return 'user_${DateTime.now().millisecondsSinceEpoch}';
  }

  // Database operations (these would be implemented based on your backend)
  Future<void> _saveToDatabase(UserModel user) async {
    // Save user to database
    // Implementation depends on your backend (Firebase, PostgreSQL, etc.)
    print('Saving user to database: ${user.id}');
  }

  Future<void> _updateInDatabase(UserModel user) async {
    // Update user in database
    // Implementation depends on your backend
    print('Updating user in database: ${user.id}');
  }

  Future<void> _deleteFromDatabase(String userId) async {
    // Delete user from database
    // Implementation depends on your backend
    print('Deleting user from database: $userId');
  }

  // Test helper methods
  void clearAllUsers() {
    _users.clear();
    _usersByPhone.clear();
  }

  int get userCount => _users.length;

  // Mock data for testing
  void addMockUsers() {
    final mockUsers = [
      UserModel(
        id: 'user_1',
        phoneNumber: '+1-555-0101',
        name: 'Alice Johnson',
        email: 'alice@example.com',
        profilePicture: '',
        isVerified: true,
        createdAt: DateTime.now().subtract(Duration(days: 30)),
        updatedAt: DateTime.now(),
        userStatus: UserStatus.active,
        emergencyContacts: [
          EmergencyContact(
            id: 'contact_1',
            name: 'Bob Johnson',
            phoneNumber: '+1-555-0102',
            relationship: 'Spouse',
            isEmergency: true,
          ),
        ],
        preferences: UserPreferences(),
        safetySettings: UserSafetySettings(),
      ),
      UserModel(
        id: 'user_2',
        phoneNumber: '+1-555-0202',
        name: 'Carol Smith',
        email: 'carol@example.com',
        profilePicture: '',
        isVerified: true,
        createdAt: DateTime.now().subtract(Duration(days: 15)),
        updatedAt: DateTime.now(),
        userStatus: UserStatus.active,
        emergencyContacts: [
          EmergencyContact(
            id: 'contact_2',
            name: 'David Smith',
            phoneNumber: '+1-555-0203',
            relationship: 'Brother',
            isEmergency: true,
          ),
        ],
        preferences: UserPreferences(),
        safetySettings: UserSafetySettings(),
      ),
    ];

    for (final user in mockUsers) {
      _users[user.id] = user;
      _usersByPhone[user.phoneNumber] = user;
    }
  }
}
