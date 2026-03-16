import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vartalap/core/config/app_routes.dart';
import 'package:vartalap/presentation/screens/auth/phone_input_screen.dart';
import 'package:vartalap/presentation/screens/auth/otp_screen.dart';
import 'package:vartalap/presentation/screens/auth/profile_setup_screen.dart';
import 'package:vartalap/presentation/screens/chats/chat_details.dart';
import 'package:vartalap/presentation/screens/chats/chats.dart';
import 'package:vartalap/presentation/screens/profile/edit_profile.dart';
import 'package:vartalap/presentation/screens/profile/profile.dart';
import 'package:vartalap/presentation/screens/settings.dart';
import 'package:vartalap/presentation/screens/startup/onboarding_screens.dart';
import 'package:vartalap/presentation/screens/startup/splash_screen.dart';

/// Application-wide [GoRouter] instance.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splashPath,
  debugLogDiagnostics: true,
  routes: [
    // ── Splash ──────────────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.splashPath,
      name: AppRoutes.splashName,
      builder: (context, state) => const SplashScreen(),
    ),

    // ── Onboarding ──────────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.onboardingPath,
      name: AppRoutes.onboardingName,
      builder: (context, state) => const OnboardingScreen(),
    ),

    // ── Auth ────────────────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.phonePath,
      name: AppRoutes.phoneName,
      builder: (context, state) => const PhoneInputScreen(),
    ),
    GoRoute(
      path: AppRoutes.otpPath,
      name: AppRoutes.otpName,
      builder: (context, state) {
        final phone = state.uri.queryParameters['phone'] ?? '';
        final vid = state.uri.queryParameters['vid'] ?? '';
        return OtpScreen(phoneNumber: phone, verificationId: vid);
      },
    ),
    GoRoute(
      path: AppRoutes.profileSetupPath,
      name: AppRoutes.profileSetupName,
      builder: (context, state) => const ProfileSetupScreen(),
    ),

    // ── Chats (with nested chat-details) ────────────────────────────────────
    GoRoute(
      path: AppRoutes.chatsPath,
      name: AppRoutes.chatsName,
      builder: (context, state) => const ChatsScreen(),
      routes: [
        GoRoute(
          // Resolves to: /chats/details/:chatId
          path: AppRoutes.chatDetailsPath,
          name: AppRoutes.chatDetailsName,
          builder: (context, state) {
            final chatId = state.pathParameters['chatId']!;
            return ChatDetailsScreen(chatId: chatId);
          },
        ),
      ],
    ),

    // ── Profile (with nested edit) ───────────────────────────────────────────
    GoRoute(
      path: AppRoutes.profilePath,
      name: AppRoutes.profileName,
      builder: (context, state) => const ProfileScreen(),
      routes: [
        GoRoute(
          // Resolves to: /profile/edit
          path: AppRoutes.editProfilePath,
          name: AppRoutes.editProfileName,
          builder: (context, state) => const EditProfileScreen(),
        ),
      ],
    ),

    // ── Settings ─────────────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.settingsPath,
      name: AppRoutes.settingsName,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],

  // ── 404 error page ─────────────────────────────────────────────────────────
  errorBuilder: (context, state) => _ErrorScreen(error: state.error),
);

class _ErrorScreen extends StatelessWidget {
  final Exception? error;

  // ignore: unused_element
  const _ErrorScreen({this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Text(
          error?.toString() ?? 'An unexpected error occurred.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
