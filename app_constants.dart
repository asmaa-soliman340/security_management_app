import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'نظام إدارة الأمن';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'نظام إدارة أمن المجمعات السكنية';
  
  // API Configuration
  static const String baseUrl = 'http://10.0.2.2:5000/api'; // Android emulator
  // static const String baseUrl = 'http://localhost:5000/api'; // iOS simulator
  // static const String baseUrl = 'https://your-backend-domain.com/api'; // Production
  
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds
  
  // Colors
  static const Color primaryColor = Color(0xFF1E3A8A); // Blue-800
  static const Color primaryLightColor = Color(0xFF3B82F6); // Blue-500
  static const Color primaryDarkColor = Color(0xFF1E40AF); // Blue-700
  static const Color secondaryColor = Color(0xFF10B981); // Green-500
  static const Color errorColor = Color(0xFFEF4444); // Red-500
  static const Color warningColor = Color(0xFFF59E0B); // Yellow-500
  static const Color successColor = Color(0xFF10B981); // Green-500
  static const Color backgroundColor = Color(0xFFF9FAFB); // Gray-50
  static const Color surfaceColor = Colors.white;
  static const Color onSurfaceColor = Color(0xFF1F2937); // Gray-800
  static const Color onPrimaryColor = Colors.white;
  
  // Text Colors
  static const Color textPrimaryColor = Color(0xFF1F2937); // Gray-800
  static const Color textSecondaryColor = Color(0xFF6B7280); // Gray-500
  static const Color textDisabledColor = Color(0xFF9CA3AF); // Gray-400
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  
  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusXXL = 24.0;
  
  // Elevation
  static const double elevationS = 2.0;
  static const double elevationM = 4.0;
  static const double elevationL = 8.0;
  static const double elevationXL = 16.0;
  
  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  
  // Local Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String selectedGateKey = 'selected_gate';
  static const String appSettingsKey = 'app_settings';
  static const String offlineVisitsKey = 'offline_visits';
  
  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String logoutEndpoint = '/auth/logout';
  static const String userEndpoint = '/auth/me';
  static const String visitsEndpoint = '/visits';
  static const String currentVisitsEndpoint = '/visits/current';
  static const String exitVisitEndpoint = '/visits/{id}/exit';
  static const String gatesEndpoint = '/gates';
  static const String ocrLicensePlateEndpoint = '/ocr/license-plate';
  static const String ocrDriverIdEndpoint = '/ocr/driver-id';
  static const String analyticsEndpoint = '/analytics/dashboard';
  
  // Visit Types
  static const String visitTypeVisitor = 'visitor';
  static const String visitTypeDelivery = 'delivery';
  static const String visitTypeMaintenance = 'maintenance';
  static const String visitTypeOther = 'other';
  
  // Visit Type Labels (Arabic)
  static const Map<String, String> visitTypeLabels = {
    visitTypeVisitor: 'زائر',
    visitTypeDelivery: 'توصيل',
    visitTypeMaintenance: 'صيانة',
    visitTypeOther: 'أخرى',
  };
  
  // User Roles
  static const String roleAdmin = 'admin';
  static const String roleManager = 'manager';
  static const String roleGuard = 'guard';
  
  // User Role Labels (Arabic)
  static const Map<String, String> roleLabels = {
    roleAdmin: 'مدير النظام',
    roleManager: 'مدير المجمع',
    roleGuard: 'حارس الأمن',
  };
  
  // Error Messages (Arabic)
  static const String networkErrorMessage = 'خطأ في الاتصال بالشبكة';
  static const String serverErrorMessage = 'خطأ في الخادم';
  static const String unknownErrorMessage = 'حدث خطأ غير متوقع';
  static const String authErrorMessage = 'خطأ في المصادقة';
  static const String permissionDeniedMessage = 'تم رفض الإذن';
  static const String cameraPermissionMessage = 'يرجى السماح بالوصول إلى الكاميرا';
  static const String storagePermissionMessage = 'يرجى السماح بالوصول إلى التخزين';
  
  // Success Messages (Arabic)
  static const String loginSuccessMessage = 'تم تسجيل الدخول بنجاح';
  static const String logoutSuccessMessage = 'تم تسجيل الخروج بنجاح';
  static const String visitCreatedMessage = 'تم تسجيل الزيارة بنجاح';
  static const String visitExitedMessage = 'تم تسجيل خروج الزيارة بنجاح';
  static const String imageProcessedMessage = 'تم معالجة الصورة بنجاح';
  
  // Validation Messages (Arabic)
  static const String requiredFieldMessage = 'هذا الحقل مطلوب';
  static const String invalidEmailMessage = 'البريد الإلكتروني غير صحيح';
  static const String passwordTooShortMessage = 'كلمة المرور قصيرة جداً';
  static const String licensePlateInvalidMessage = 'رقم اللوحة غير صحيح';
  
  // Camera Settings
  static const double cameraAspectRatio = 16 / 9;
  static const int imageQuality = 85;
  static const int maxImageWidth = 1920;
  static const int maxImageHeight = 1080;
  
  // OCR Settings
  static const double ocrConfidenceThreshold = 0.7;
  static const int maxOcrRetries = 3;
  
  // Offline Settings
  static const int maxOfflineVisits = 100;
  static const Duration syncInterval = Duration(minutes: 5);
  
  // UI Settings
  static const int maxVisitsPerPage = 20;
  static const Duration refreshInterval = Duration(seconds: 30);
  static const int maxRecentVisits = 10;
  
  // File Paths
  static const String imagesPath = 'assets/images/';
  static const String iconsPath = 'assets/icons/';
  static const String animationsPath = 'assets/animations/';
  static const String fontsPath = 'assets/fonts/';
  
  // Image Assets
  static const String logoImage = '${imagesPath}logo.png';
  static const String placeholderImage = '${imagesPath}placeholder.png';
  static const String licensePlateImage = '${imagesPath}license_plate.png';
  static const String driverIdImage = '${imagesPath}driver_id.png';
  
  // Icon Assets
  static const String securityIcon = '${iconsPath}security.svg';
  static const String cameraIcon = '${iconsPath}camera.svg';
  static const String visitorsIcon = '${iconsPath}visitors.svg';
  static const String reportsIcon = '${iconsPath}reports.svg';
  
  // Animation Assets
  static const String loadingAnimation = '${animationsPath}loading.json';
  static const String successAnimation = '${animationsPath}success.json';
  static const String errorAnimation = '${animationsPath}error.json';
  static const String cameraAnimation = '${animationsPath}camera.json';
  
  // Regular Expressions
  static const String emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phoneRegex = r'^[0-9]{10,11}$';
  static const String licensePlateNumbersRegex = r'^[0-9]{1,4}$';
  static const String licensePlateLettersRegex = r'^[\u0600-\u06FF\s]{1,10}$';
  
  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';
  static const String arabicDateFormat = 'dd/MM/yyyy';
  static const String arabicTimeFormat = 'hh:mm a';
  static const String arabicDateTimeFormat = 'dd/MM/yyyy hh:mm a';
}

