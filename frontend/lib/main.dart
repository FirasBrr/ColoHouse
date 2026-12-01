import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'app.dart';
import 'core/ads/interstitial_service.dart';
import 'core/l10n/locale_provider.dart';
import 'core/push/push_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase config comes from android/app/google-services.json
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Saved language and Google Mobile Ads (test ads only) before the first screen
  await LocaleNotifier.loadSaved();
  MobileAds.instance.initialize();

  // One container for the app and the push service (it navigates and refreshes providers)
  final container = ProviderContainer();
  await container.read(pushServiceProvider).init();
  // First full-screen test ad loads now, so it's ready at the first natural break
  container.read(interstitialProvider);

  runApp(UncontrolledProviderScope(container: container, child: const ColohouseApp()));
}
