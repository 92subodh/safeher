import 'package:flutter/material.dart';
import '../screens/welcome_screen.dart';
import '../screens/login/phone_input_screen.dart';
import '../screens/login/otp_verification_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/share_location/share_location_screen.dart';
import '../screens/sos/sos_screen.dart';
import '../screens/fake_call/fake_call_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppRoutes {
  // Route names
  static const String welcome = '/welcome';
  static const String phoneInput = '/phone-input';
  static const String otpVerification = '/otp-verification';
  static const String home = '/home';
  static const String shareLocation = '/share-location';
  static const String sos = '/sos';
  static const String fakeCall = '/fake-call';
  static const String profile = '/profile';

  // Route generator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcome:
        return MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );
      
      case phoneInput:
        return MaterialPageRoute(
          builder: (_) => const PhoneInputScreen(),
          settings: settings,
        );
      
      case otpVerification:
        final args = settings.arguments as Map<String, dynamic>?;
        final phoneNumber = args?['phoneNumber'] as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => OtpVerificationScreen(phoneNumber: phoneNumber),
          settings: settings,
        );
      
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      
      case shareLocation:
        return MaterialPageRoute(
          builder: (_) => const ShareLocationScreen(),
          settings: settings,
        );
      
      case sos:
        return MaterialPageRoute(
          builder: (_) => const SosScreen(),
          settings: settings,
        );
      
      case fakeCall:
        return MaterialPageRoute(
          builder: (_) => const FakeCallScreen(),
          settings: settings,
        );
      
      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
          settings: settings,
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );
    }
  }

  // Navigation helpers
  static void navigateToWelcome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context, 
      welcome, 
      (route) => false,
    );
  }

  static void navigateToPhoneInput(BuildContext context) {
    Navigator.pushNamed(context, phoneInput);
  }

  static void navigateToOtpVerification(BuildContext context, String phoneNumber) {
    Navigator.pushNamed(
      context, 
      otpVerification, 
      arguments: {'phoneNumber': phoneNumber},
    );
  }

  static void navigateToHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context, 
      home, 
      (route) => false,
    );
  }

  static void navigateToShareLocation(BuildContext context) {
    Navigator.pushNamed(context, shareLocation);
  }

  static void navigateToSos(BuildContext context) {
    Navigator.pushNamed(context, sos);
  }

  static void navigateToFakeCall(BuildContext context) {
    Navigator.pushNamed(context, fakeCall);
  }

  static void navigateToProfile(BuildContext context) {
    Navigator.pushNamed(context, profile);
  }

  static void goBack(BuildContext context) {
    Navigator.pop(context);
  }

  static void goBackToRoot(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }
}
