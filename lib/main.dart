import 'dart:ui';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:qul_surah/ads/adscontroller.dart';
import 'package:qul_surah/ads/purchase_controller.dart';
import 'package:qul_surah/firebase_options.dart';
import 'package:qul_surah/views/onboard_screens/onboard_screen_1.dart';

Future<void> main() async {
  // Ensures Flutter engine is initialized before Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  final initStatus = await MobileAds.instance.initialize();
  debugPrint("📱 [AdMob] Initialization Status: ${initStatus.adapterStatuses}");

  // ✅ Set test device IDs for AdMob (iOS and Android)
  // Note: For iOS, you can also use Google's test ad unit IDs:
  // Banner: ca-app-pub-3940256099942544/2934735716
  // Interstitial: ca-app-pub-3940256099942544/4411468910
  // Rewarded: ca-app-pub-3940256099942544/1712485313
  RequestConfiguration configuration = RequestConfiguration(
    testDeviceIds: [
      "295993953FD100081CF7C984D319B7DE",
    ],
  );
  MobileAds.instance.updateRequestConfiguration(configuration);
  debugPrint(
      "📱 [AdMob] Test device IDs configured: ${configuration.testDeviceIds}");

  // Run the app
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GetAds()),
        ChangeNotifierProvider(create: (_) => PurchaseController()),
      ],
      child: const MyApp(),
    ),
  );
}

FirebaseAnalytics analytics = FirebaseAnalytics.instance;
FirebaseAnalyticsObserver observer =
    FirebaseAnalyticsObserver(analytics: analytics);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const OnboardScreen1(),
      navigatorObservers: [observer],
    );
  }
}
