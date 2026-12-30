
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../screens/meal_detail_screen.dart';

class NotificationService {
  NotificationService._();

  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  static const String topic = 'daily_recipe';

  static Future<void> init() async {
    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    if (!kIsWeb) {
      await messaging.subscribeToTopic(topic);
    }

    try {
      final token = await messaging.getToken();
      debugPrint('FCM token: $token');
    } catch (e) {
      debugPrint('Could not get FCM token: $e');
    }

    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen((_) => _openRandomRecipe());

    final initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openRandomRecipe());
    }
  }

  static void _onForegroundMessage(RemoteMessage message) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message.notification?.title ?? 'Recipe of the day'),
        action: SnackBarAction(label: 'Open', onPressed: _openRandomRecipe),
      ),
    );
  }

  static void _openRandomRecipe() {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => const MealDetailScreen()),
    );
  }
}