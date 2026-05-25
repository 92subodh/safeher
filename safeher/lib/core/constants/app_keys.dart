/// App-wide key constants for SafeHer
class AppKeys {
  // Storage keys
  static const String userToken = 'user_token';
  static const String userData = 'user_data';
  static const String userPreferences = 'user_preferences';
  static const String userSafetySettings = 'user_safety_settings';
  static const String emergencyContacts = 'emergency_contacts';
  static const String locationHistory = 'location_history';
  static const String sosHistory = 'sos_history';
  static const String appSettings = 'app_settings';
  static const String onboardingCompleted = 'onboarding_completed';
  static const String firstLaunch = 'first_launch';
  static const String lastLocationUpdate = 'last_location_update';
  static const String lastSosActivation = 'last_sos_activation';
  
  // Shared preferences keys
  static const String prefThemeMode = 'pref_theme_mode';
  static const String prefLanguage = 'pref_language';
  static const String prefNotifications = 'pref_notifications';
  static const String prefLocationTracking = 'pref_location_tracking';
  static const String prefAutoSos = 'pref_auto_sos';
  static const String prefPanicButton = 'pref_panic_button';
  static const String prefEmergencyAlerts = 'pref_emergency_alerts';
  static const String prefSafetyCheck = 'pref_safety_check';
  static const String prefPushNotifications = 'pref_push_notifications';
  static const String prefSmsNotifications = 'pref_sms_notifications';
  static const String prefEmailNotifications = 'pref_email_notifications';
  
  // Route keys
  static const String welcomeRoute = 'welcome_route';
  static const String phoneInputRoute = 'phone_input_route';
  static const String otpVerificationRoute = 'otp_verification_route';
  static const String homeRoute = 'home_route';
  static const String shareLocationRoute = 'share_location_route';
  static const String sosRoute = 'sos_route';
  static const String fakeCallRoute = 'fake_call_route';
  static const String profileRoute = 'profile_route';
  static const String settingsRoute = 'settings_route';
  static const String helpRoute = 'help_route';
  static const String aboutRoute = 'about_route';
  
  // Form field keys
  static const String phoneNumberField = 'phone_number_field';
  static const String otpField = 'otp_field';
  static const String nameField = 'name_field';
  static const String emailField = 'email_field';
  static const String contactNameField = 'contact_name_field';
  static const String contactPhoneField = 'contact_phone_field';
  static const String relationshipField = 'relationship_field';
  static const String sosReasonField = 'sos_reason_field';
  static const String callerNameField = 'caller_name_field';
  static const String callerNumberField = 'caller_number_field';
  
  // Button keys
  static const String sendOtpButton = 'send_otp_button';
  static const String verifyOtpButton = 'verify_otp_button';
  static const String resendOtpButton = 'resend_otp_button';
  static const String loginButton = 'login_button';
  static const String signUpButton = 'sign_up_button';
  static const String signOutButton = 'sign_out_button';
  static const String saveButton = 'save_button';
  static const String cancelButton = 'cancel_button';
  static const String deleteButton = 'delete_button';
  static const String editButton = 'edit_button';
  static const String addButton = 'add_button';
  static const String removeButton = 'remove_button';
  static const String activateSosButton = 'activate_sos_button';
  static const String deactivateSosButton = 'deactivate_sos_button';
  static const String startSharingButton = 'start_sharing_button';
  static const String stopSharingButton = 'stop_sharing_button';
  static const String startFakeCallButton = 'start_fake_call_button';
  static const String stopFakeCallButton = 'stop_fake_call_button';
  
  // Navigation keys
  static const String bottomNavBar = 'bottom_nav_bar';
  static const String homeTab = 'home_tab';
  static const String shareLocationTab = 'share_location_tab';
  static const String sosTab = 'sos_tab';
  static const String fakeCallTab = 'fake_call_tab';
  static const String profileTab = 'profile_tab';
  static const String appBar = 'app_bar';
  static const String drawer = 'drawer';
  static const String backButton = 'back_button';
  static const String closeButton = 'close_button';
  
  // List and item keys
  static const String emergencyContactsList = 'emergency_contacts_list';
  static const String contactItem = 'contact_item';
  static const String locationHistoryList = 'location_history_list';
  static const String locationItem = 'location_item';
  static const String sosHistoryList = 'sos_history_list';
  static const String sosItem = 'sos_item';
  static const String nearbyPlacesList = 'nearby_places_list';
  static const String placeItem = 'place_item';
  static const String safetyTipsList = 'safety_tips_list';
  static const String tipItem = 'tip_item';
  
  // Dialog keys
  static const String confirmationDialog = 'confirmation_dialog';
  static const String errorDialog = 'error_dialog';
  static const String successDialog = 'success_dialog';
  static const String permissionDialog = 'permission_dialog';
  static const String contactPickerDialog = 'contact_picker_dialog';
  static const String durationPickerDialog = 'duration_picker_dialog';
  static const String sosReasonDialog = 'sos_reason_dialog';
  
  // Card keys
  static const String userProfileCard = 'user_profile_card';
  static const String emergencyContactCard = 'emergency_contact_card';
  static const String locationCard = 'location_card';
  static const String sosCard = 'sos_card';
  static const String safetyTipCard = 'safety_tip_card';
  static const String nearbyPlaceCard = 'nearby_place_card';
  static const String quickActionCard = 'quick_action_card';
  
  // Input keys
  static const String phoneInput = 'phone_input';
  static const String otpInput = 'otp_input';
  static const String nameInput = 'name_input';
  static const String emailInput = 'email_input';
  static const String searchInput = 'search_input';
  static const String reasonInput = 'reason_input';
  static const String durationInput = 'duration_input';
  
  // Switch keys
  static const String locationTrackingSwitch = 'location_tracking_switch';
  static const String autoSosSwitch = 'auto_sos_switch';
  static const String panicButtonSwitch = 'panic_button_switch';
  static const String emergencyAlertsSwitch = 'emergency_alerts_switch';
  static const String safetyCheckSwitch = 'safety_check_switch';
  static const String pushNotificationsSwitch = 'push_notifications_switch';
  static const String smsNotificationsSwitch = 'sms_notifications_switch';
  static const String emailNotificationsSwitch = 'email_notifications_switch';
  
  // Slider keys
  static const String locationUpdateIntervalSlider = 'location_update_interval_slider';
  static const String safetyCheckIntervalSlider = 'safety_check_interval_slider';
  static const String sosTimeoutSlider = 'sos_timeout_slider';
  
  // Dropdown keys
  static const String themeModeDropdown = 'theme_mode_dropdown';
  static const String languageDropdown = 'language_dropdown';
  static const String relationshipDropdown = 'relationship_dropdown';
  static const String durationDropdown = 'duration_dropdown';
  
  // Checkbox keys
  static const String emergencyContactCheckbox = 'emergency_contact_checkbox';
  static const String shareLocationCheckbox = 'share_location_checkbox';
  static const String autoShareCheckbox = 'auto_share_checkbox';
  
  // Radio button keys
  static const String locationAccuracyRadio = 'location_accuracy_radio';
  static const String sosPriorityRadio = 'sos_priority_radio';
  static const String notificationTypeRadio = 'notification_type_radio';
  
  // Map keys
  static const String mapView = 'map_view';
  static const String currentLocationMarker = 'current_location_marker';
  static const String destinationMarker = 'destination_marker';
  static const String waypointMarker = 'waypoint_marker';
  static const String dangerZoneMarker = 'danger_zone_marker';
  static const String policeStationMarker = 'police_station_marker';
  static const String hospitalMarker = 'hospital_marker';
  static const String safeZoneMarker = 'safe_zone_marker';
  
  // Animation keys
  static const String sosPulseAnimation = 'sos_pulse_animation';
  static const String locationSharingAnimation = 'location_sharing_animation';
  static const String fakeCallAnimation = 'fake_call_animation';
  static const String loadingAnimation = 'loading_animation';
  static const String successAnimation = 'success_animation';
  static const String errorAnimation = 'error_animation';
  
  // Timer keys
  static const String otpTimer = 'otp_timer';
  static const String sosTimer = 'sos_timer';
  static const String locationSharingTimer = 'location_sharing_timer';
  static const String fakeCallTimer = 'fake_call_timer';
  static const String safetyCheckTimer = 'safety_check_timer';
  
  // Permission keys
  static const String locationPermission = 'location_permission';
  static const String phonePermission = 'phone_permission';
  static const String contactsPermission = 'contacts_permission';
  static const String cameraPermission = 'camera_permission';
  static const String microphonePermission = 'microphone_permission';
  static const String storagePermission = 'storage_permission';
  
  // Error keys
  static const String networkError = 'network_error';
  static const String permissionError = 'permission_error';
  static const String validationError = 'validation_error';
  static const String serverError = 'server_error';
  static const String locationError = 'location_error';
  static const String otpError = 'otp_error';
  static const String authError = 'auth_error';
  
  // Success keys
  static const String loginSuccess = 'login_success';
  static const String otpSentSuccess = 'otp_sent_success';
  static const String otpVerifiedSuccess = 'otp_verified_success';
  static const String profileUpdatedSuccess = 'profile_updated_success';
  static const String contactAddedSuccess = 'contact_added_success';
  static const String contactDeletedSuccess = 'contact_deleted_success';
  static const String locationSharedSuccess = 'location_shared_success';
  static const String sosActivatedSuccess = 'sos_activated_success';
  static const String fakeCallStartedSuccess = 'fake_call_started_success';
  
  // Warning keys
  static const String locationPermissionWarning = 'location_permission_warning';
  static const String lowBatteryWarning = 'low_battery_warning';
  static const String networkWarning = 'network_warning';
  static const String storageWarning = 'storage_warning';
  static const String sosTimeoutWarning = 'sos_timeout_warning';
  
  // Info keys
  static const String locationServicesInfo = 'location_services_info';
  static const String batteryOptimizationInfo = 'battery_optimization_info';
  static const String dataUsageInfo = 'data_usage_info';
  static const String privacyInfo = 'privacy_info';
  static const String safetyInfo = 'safety_info';
  
  // Debug keys
  static const String debugMode = 'debug_mode';
  static const String mockOtpMode = 'mock_otp_mode';
  static const String testMode = 'test_mode';
  static const String developerMode = 'developer_mode';
  static const String performanceMode = 'performance_mode';
}
