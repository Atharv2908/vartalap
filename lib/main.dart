import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vartalap/core/config/app_router.dart';
import 'package:vartalap/core/config/app_theme.dart';

import 'core/service/notification_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  //Register background handler for Firebase Messaging
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  //initialize notification service
  await NotificationService.instance.initialize();

  await FirebaseMessaging.instance.requestPermission();


  try {
    await FirebaseMessaging.instance.getToken().then((token) {
      print("FCM TOKEN: $token");
    });
    // final token = await NotificationService.instance.getDeviceToken();
    // debugPrint('FCM Token: $token');
  } catch (e) {
    debugPrint('Failed to get FCM token: $e');
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Vartalap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
