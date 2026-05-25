/// App-wide string constants for SafeHer
class AppStrings {
  // App information
  static const String appName = 'SafeHer';
  static const String appTagline = 'Your Safety, Our Priority';
  static const String appVersion = '1.0.0';
  
  // Welcome/Onboarding
  static const String welcomeTitle = 'Welcome to SafeHer';
  static const String welcomeSubtitle = 'Your personal safety companion';
  static const String getStarted = 'Get Started';
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String previous = 'Previous';
  
  // Authentication
  static const String login = 'Login';
  static const String signUp = 'Sign Up';
  static const String signOut = 'Sign Out';
  static const String phoneNumber = 'Phone Number';
  static const String enterPhoneNumber = 'Enter your phone number';
  static const String phoneNumberHint = '+1 (555) 123-4567';
  static const String sendOtp = 'Send OTP';
  static const String resendOtp = 'Resend OTP';
  static const String otpVerification = 'OTP Verification';
  static const String enterOtp = 'Enter the 6-digit code sent to your phone';
  static const String otpHint = '123456';
  static const String verifyOtp = 'Verify OTP';
  static const String otpSent = 'OTP sent successfully';
  static const String otpVerified = 'OTP verified successfully';
  static const String invalidOtp = 'Invalid OTP';
  static const String otpExpired = 'OTP has expired';
  static const String maxAttemptsExceeded = 'Maximum attempts exceeded';
  
  // Navigation
  static const String home = 'Home';
  static const String shareLocation = 'Share Location';
  static const String sos = 'SOS';
  static const String fakeCall = 'Fake Call';
  static const String profile = 'Profile';
  static const String settings = 'Settings';
  static const String help = 'Help';
  static const String about = 'About';
  
  // Home Screen
  static const String homeTitle = 'SafeHer';
  static const String currentLocation = 'Current Location';
  static const String nearbyPlaces = 'Nearby Places';
  static const String emergencyContacts = 'Emergency Contacts';
  static const String safetyTips = 'Safety Tips';
  static const String quickActions = 'Quick Actions';
  
  // Location Sharing
  static const String shareLocationTitle = 'Share Location';
  static const String shareWithContacts = 'Share with contacts';
  static const String selectContacts = 'Select Contacts';
  static const String shareDuration = 'Share Duration';
  static const String startSharing = 'Start Sharing';
  static const String stopSharing = 'Stop Sharing';
  static const String locationShared = 'Location shared successfully';
  static const String locationSharingStopped = 'Location sharing stopped';
  static const String noContactsSelected = 'Please select at least one contact';
  
  // SOS
  static const String sosTitle = 'Emergency SOS';
  static const String sosActivated = 'SOS Activated';
  static const String sosDeactivated = 'SOS Deactivated';
  static const String sosActive = 'SOS is active';
  static const String sosInactive = 'SOS is inactive';
  static const String activateSos = 'Activate SOS';
  static const String deactivateSos = 'Deactivate SOS';
  static const String sosReason = 'Reason for SOS';
  static const String sosReasonHint = 'Enter reason (optional)';
  static const String sosLocation = 'SOS Location';
  static const String sosContacts = 'SOS Contacts';
  static const String sosHistory = 'SOS History';
  static const String sosDuration = 'SOS Duration';
  
  // Fake Call
  static const String fakeCallTitle = 'Fake Call';
  static const String fakeCallDescription = 'Schedule a fake incoming call';
  static const String callerName = 'Caller Name';
  static const String callerNameHint = 'Enter caller name';
  static const String callerNumber = 'Caller Number';
  static const String callerNumberHint = 'Enter caller number';
  static const String callDelay = 'Call Delay';
  static const String startFakeCall = 'Start Fake Call';
  static const String stopFakeCall = 'Stop Fake Call';
  static const String fakeCallActive = 'Fake call is active';
  static const String fakeCallIncoming = 'Incoming call...';
  
  // Profile
  static const String profileTitle = 'Profile';
  static const String personalInfo = 'Personal Information';
  static const String name = 'Name';
  static const String nameHint = 'Enter your full name';
  static const String email = 'Email';
  static const String emailHint = 'Enter your email address';
  static const String profilePicture = 'Profile Picture';
  static const String changePicture = 'Change Picture';
  static const String removePicture = 'Remove Picture';
  static const String saveChanges = 'Save Changes';
  static const String changesSaved = 'Changes saved successfully';
  
  // Emergency Contacts
  static const String emergencyContactsTitle = 'Emergency Contacts';
  static const String addContact = 'Add Contact';
  static const String editContact = 'Edit Contact';
  static const String deleteContact = 'Delete Contact';
  static const String contactName = 'Contact Name';
  static const String contactNameHint = 'Enter contact name';
  static const String contactPhone = 'Contact Phone';
  static const String contactPhoneHint = 'Enter contact phone';
  static const String relationship = 'Relationship';
  static const String relationshipHint = 'e.g., Spouse, Parent, Friend';
  static const String isEmergencyContact = 'Emergency Contact';
  static const String maxContacts = 'Maximum 5 emergency contacts allowed';
  
  // Safety Settings
  static const String safetySettingsTitle = 'Safety Settings';
  static const String locationTracking = 'Location Tracking';
  static const String locationTrackingDescription = 'Allow app to track your location';
  static const String autoSos = 'Auto SOS';
  static const String autoSosDescription = 'Automatically activate SOS in emergency situations';
  static const String panicButton = 'Panic Button';
  static const String panicButtonDescription = 'Enable panic button for quick SOS activation';
  static const String emergencyAlerts = 'Emergency Alerts';
  static const String emergencyAlertsDescription = 'Receive emergency alerts and notifications';
  static const String safetyCheck = 'Safety Check';
  static const String safetyCheckDescription = 'Periodic safety check reminders';
  
  // Notifications
  static const String notifications = 'Notifications';
  static const String pushNotifications = 'Push Notifications';
  static const String smsNotifications = 'SMS Notifications';
  static const String emailNotifications = 'Email Notifications';
  static const String sosNotifications = 'SOS Notifications';
  static const String locationNotifications = 'Location Notifications';
  static const String safetyNotifications = 'Safety Notifications';
  
  // Permissions
  static const String permissions = 'Permissions';
  static const String locationPermission = 'Location Permission';
  static const String locationPermissionDescription = 'Required for location sharing and SOS';
  static const String phonePermission = 'Phone Permission';
  static const String phonePermissionDescription = 'Required for emergency calls';
  static const String contactsPermission = 'Contacts Permission';
  static const String contactsPermissionDescription = 'Required to access emergency contacts';
  static const String cameraPermission = 'Camera Permission';
  static const String cameraPermissionDescription = 'Required for profile picture';
  static const String grantPermission = 'Grant Permission';
  static const String permissionDenied = 'Permission denied';
  static const String permissionRequired = 'This permission is required for the app to function properly';
  
  // Error Messages
  static const String error = 'Error';
  static const String somethingWentWrong = 'Something went wrong';
  static const String tryAgain = 'Try Again';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String confirm = 'Confirm';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String remove = 'Remove';
  static const String close = 'Close';
  static const String back = 'Back';
  
  // Success Messages
  static const String success = 'Success';
  static const String operationCompleted = 'Operation completed successfully';
  static const String saved = 'Saved';
  static const String updated = 'Updated';
  static const String deleted = 'Deleted';
  static const String added = 'Added';
  static const String removed = 'Removed';
  
  // Loading States
  static const String loading = 'Loading...';
  static const String pleaseWait = 'Please wait...';
  static const String processing = 'Processing...';
  static const String sending = 'Sending...';
  static const String verifying = 'Verifying...';
  static const String updating = 'Updating...';
  
  // Validation Messages
  static const String required = 'This field is required';
  static const String invalidFormat = 'Invalid format';
  static const String invalidPhone = 'Invalid phone number';
  static const String invalidEmail = 'Invalid email address';
  static const String invalidOtp = 'Invalid OTP';
  static const String passwordTooShort = 'Password is too short';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  
  // Time and Duration
  static const String now = 'Now';
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String tomorrow = 'Tomorrow';
  static const String minutes = 'minutes';
  static const String hours = 'hours';
  static const String days = 'days';
  static const String seconds = 'seconds';
  
  // Map and Location
  static const String map = 'Map';
  static const String satellite = 'Satellite';
  static const String terrain = 'Terrain';
  static const String traffic = 'Traffic';
  static const String myLocation = 'My Location';
  static const String searchLocation = 'Search Location';
  static const String directions = 'Directions';
  static const String nearby = 'Nearby';
  static const String distance = 'Distance';
  static const String duration = 'Duration';
  
  // Help and Support
  static const String helpTitle = 'Help & Support';
  static const String faq = 'Frequently Asked Questions';
  static const String contactSupport = 'Contact Support';
  static const String reportBug = 'Report Bug';
  static const String suggestFeature = 'Suggest Feature';
  static const String userGuide = 'User Guide';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfService = 'Terms of Service';
  static const String aboutApp = 'About App';
  
  // Version and Build
  static const String version = 'Version';
  static const String buildNumber = 'Build Number';
  static const String lastUpdated = 'Last Updated';
  static const String developer = 'Developer';
  static const String copyright = 'Copyright';
  static const String allRightsReserved = 'All rights reserved';
}
