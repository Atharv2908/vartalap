/// Central place for all named route paths and names used with GoRouter.
class AppRoutes {
  AppRoutes._();

  // ── Startup ──────────────────────────────────────────────────────────────
  static const String splashPath = '/';
  static const String splashName = 'splash';

  static const String onboardingPath = '/onboarding';
  static const String onboardingName = 'onboarding';

  // ── Auth ─────────────────────────────────────────────────────────────────
  static const String phonePath = '/phone';
  static const String phoneName = 'phone';

  static const String profileSetupPath = '/profile-setup';
  static const String profileSetupName = 'profileSetup';

  static const String otpPath = '/otp';
  static const String otpName = 'otp';

  // ── Chats ────────────────────────────────────────────────────────────────
  static const String chatsPath = '/chats';
  static const String chatsName = 'chats';

  /// Full path: /chats/:chatId
  static const String chatDetailsPath = 'details/:chatId';
  static const String chatDetailsName = 'chatDetails';

  // ── Profile ──────────────────────────────────────────────────────────────
  static const String profilePath = '/profile';
  static const String profileName = 'profile';

  static const String editProfilePath = 'edit';
  static const String editProfileName = 'editProfile';

  // ── Settings ─────────────────────────────────────────────────────────────
  static const String settingsPath = '/settings';
  static const String settingsName = 'settings';
}

