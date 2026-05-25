import '../../data/models/user_model.dart';
import 'otp_service.dart';

abstract class AuthService {
  Future<UserModel?> getCurrentUser();
  Future<bool> sendOtp(String phoneNumber);
  Future<UserModel?> verifyOtp(String phoneNumber, String otp);
  Future<bool> updateProfile(UserModel user);
  Future<bool> checkUserExists(String phoneNumber);
  Future<void> signOut();
}

class AuthServiceImpl implements AuthService {
  final OtpService _otpService;
  
  AuthServiceImpl(this._otpService);

  @override
  Future<UserModel?> getCurrentUser() async {
    // This would typically check local storage, secure storage, or backend
    // For now, return null to indicate no authenticated user
    return null;
  }

  @override
  Future<bool> sendOtp(String phoneNumber) async {
    try {
      // Validate phone number format
      if (!_isValidPhoneNumber(phoneNumber)) {
        throw Exception('Invalid phone number format');
      }

      // Send OTP using the OTP service
      final success = await _otpService.sendOtp(phoneNumber);
      
      if (success) {
        // Store phone number for verification
        await _storePhoneNumber(phoneNumber);
        return true;
      }
      
      return false;
    } catch (e) {
      throw Exception('Failed to send OTP: $e');
    }
  }

  @override
  Future<UserModel?> verifyOtp(String phoneNumber, String otp) async {
    try {
      // Validate OTP format
      if (!_isValidOtp(otp)) {
        throw Exception('Invalid OTP format');
      }

      // Verify OTP using the OTP service
      final isValid = await _otpService.verifyOtp(phoneNumber, otp);
      
      if (isValid) {
        // Create or get user
        final user = await _createOrGetUser(phoneNumber);
        
        // Store authentication state
        await _storeAuthState(user);
        
        return user;
      }
      
      return null;
    } catch (e) {
      throw Exception('Failed to verify OTP: $e');
    }
  }

  @override
  Future<bool> updateProfile(UserModel user) async {
    try {
      // Validate user data
      if (!_isValidUser(user)) {
        throw Exception('Invalid user data');
      }

      // Update user profile (local storage or backend)
      await _updateUserProfile(user);
      
      return true;
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  @override
  Future<bool> checkUserExists(String phoneNumber) async {
    try {
      // Check if user exists in local storage or backend
      final user = await _getUserByPhone(phoneNumber);
      return user != null;
    } catch (e) {
      throw Exception('Failed to check user existence: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      // Clear authentication state
      await _clearAuthState();
      
      // Clear user data
      await _clearUserData();
    } catch (e) {
      throw Exception('Failed to sign out: $e');
    }
  }

  // Private helper methods
  bool _isValidPhoneNumber(String phoneNumber) {
    // Basic phone number validation
    // Remove all non-digit characters
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    
    // Check if it's a valid length (7-15 digits)
    return digits.length >= 7 && digits.length <= 15;
  }

  bool _isValidOtp(String otp) {
    // OTP should be 6 digits
    return otp.length == 6 && RegExp(r'^\d{6}$').hasMatch(otp);
  }

  bool _isValidUser(UserModel user) {
    // Basic user validation
    return user.phoneNumber.isNotEmpty && 
           user.name.isNotEmpty &&
           user.id.isNotEmpty;
  }

  Future<void> _storePhoneNumber(String phoneNumber) async {
    // Store phone number in local storage for verification
    // This would typically use SharedPreferences or secure storage
  }

  Future<UserModel> _createOrGetUser(String phoneNumber) async {
    // Check if user already exists
    final existingUser = await _getUserByPhone(phoneNumber);
    
    if (existingUser != null) {
      return existingUser;
    }

    // Create new user
    final newUser = UserModel(
      id: _generateUserId(),
      phoneNumber: phoneNumber,
      name: '', // Will be filled in profile
      email: '',
      profilePicture: '',
      isVerified: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      userStatus: UserStatus.active,
      emergencyContacts: [],
      preferences: UserPreferences(),
      safetySettings: UserSafetySettings(),
    );

    // Store new user
    await _storeUser(newUser);
    
    return newUser;
  }

  Future<void> _storeAuthState(UserModel user) async {
    // Store authentication state in local storage
    // This would typically use SharedPreferences or secure storage
  }

  Future<void> _updateUserProfile(UserModel user) async {
    // Update user profile in local storage or backend
    // This would typically use SharedPreferences, secure storage, or API call
  }

  Future<UserModel?> _getUserByPhone(String phoneNumber) async {
    // Get user by phone number from local storage or backend
    // This would typically use SharedPreferences, secure storage, or API call
    return null;
  }

  Future<void> _storeUser(UserModel user) async {
    // Store user in local storage or backend
    // This would typically use SharedPreferences, secure storage, or API call
  }

  Future<void> _clearAuthState() async {
    // Clear authentication state from local storage
    // This would typically use SharedPreferences or secure storage
  }

  Future<void> _clearUserData() async {
    // Clear user data from local storage
    // This would typically use SharedPreferences or secure storage
  }

  String _generateUserId() {
    // Generate a unique user ID
    // This would typically use UUID or a backend-generated ID
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
