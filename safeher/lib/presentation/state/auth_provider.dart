import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  
  AuthProvider(this._authService);

  // State variables
  UserModel? _currentUser;
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _error;
  String? _phoneNumber;
  bool _otpSent = false;
  bool _otpVerified = false;

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get error => _error;
  String? get phoneNumber => _phoneNumber;
  bool get otpSent => _otpSent;
  bool get otpVerified => _otpVerified;

  // Initialize auth state
  Future<void> initialize() async {
    _setLoading(true);
    try {
      final user = await _authService.getCurrentUser();
      if (user != null) {
        _currentUser = user;
        _isAuthenticated = true;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Send OTP
  Future<bool> sendOtp(String phone) async {
    _setLoading(true);
    _error = null;
    
    try {
      final success = await _authService.sendOtp(phone);
      if (success) {
        _phoneNumber = phone;
        _otpSent = true;
        notifyListeners();
        return true;
      } else {
        _error = 'Failed to send OTP';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Verify OTP
  Future<bool> verifyOtp(String otp) async {
    if (_phoneNumber == null) {
      _error = 'Phone number not found';
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final user = await _authService.verifyOtp(_phoneNumber!, otp);
      if (user != null) {
        _currentUser = user;
        _isAuthenticated = true;
        _otpVerified = true;
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = 'Invalid OTP';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Resend OTP
  Future<bool> resendOtp() async {
    if (_phoneNumber == null) {
      _error = 'Phone number not found';
      return false;
    }

    return await sendOtp(_phoneNumber!);
  }

  // Sign out
  Future<void> signOut() async {
    _setLoading(true);
    try {
      await _authService.signOut();
      _resetState();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Update user profile
  Future<bool> updateProfile(UserModel updatedUser) async {
    _setLoading(true);
    _error = null;

    try {
      final success = await _authService.updateProfile(updatedUser);
      if (success) {
        _currentUser = updatedUser;
        notifyListeners();
        return true;
      } else {
        _error = 'Failed to update profile';
        return false;
      }
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Check if user exists
  Future<bool> checkUserExists(String phone) async {
    try {
      return await _authService.checkUserExists(phone);
    } catch (e) {
      _error = e.toString();
      return false;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Reset OTP state
  void resetOtpState() {
    _otpSent = false;
    _otpVerified = false;
    _phoneNumber = null;
    notifyListeners();
  }

  // Private methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _resetState() {
    _currentUser = null;
    _isAuthenticated = false;
    _otpSent = false;
    _otpVerified = false;
    _phoneNumber = null;
    _error = null;
    notifyListeners();
  }
}
