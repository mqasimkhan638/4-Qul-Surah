import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:qul_surah/ads/adscontroller.dart';

class AppOpenAdManager {
  static final AppOpenAdManager _instance = AppOpenAdManager._internal();
  factory AppOpenAdManager() => _instance;
  AppOpenAdManager._internal();

  final String openAdId =
      "ca-app-pub-3940256099942544/9257395921"; //est d for android
  final String iosTestId = "ca-app-pub-3940256099942544/9257395921";

  AppOpenAd? _appOpenAd;
  bool _isShowingAd = false;
  bool toShow = true;

  final adsController = GetAds();

  void loadShowAd() {
    if (!toShow) {
      debugPrint("🚫 AppOpenAd: Skipped due to flag");
      return;
    }

    debugPrint("📦 AppOpenAd: Loading...");
    _loadAd();
  }

  void _loadAd() {
    AppOpenAd.load(
      adUnitId: Platform.isAndroid ? openAdId : iosTestId,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint("✅ AppOpenAd: Loaded");
          _appOpenAd = ad;

          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              debugPrint("🛑 AppOpenAd: Dismissed");
              _isShowingAd = false;
              ad.dispose();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              debugPrint("❌ AppOpenAd: Failed to show - $error");
              _isShowingAd = false;
              ad.dispose();
            },
          );

          _showAdIfAvailable();
        },
        onAdFailedToLoad: (error) async {
          debugPrint("❌ AppOpenAd: Load failed - $error");
          debugPrint("📲 AppOpenAd: Fallback to AppLovin");
          await adsController.showAppLovinOpenAd();
        },
      ),
    );
  }

  void _showAdIfAvailable() {
    if (_appOpenAd == null) {
      debugPrint("⚠️ AppOpenAd: Ad not available to show");
      return;
    }

    if (_isShowingAd) {
      debugPrint("⚠️ AppOpenAd: Ad already showing");
      return;
    }

    debugPrint("🚀 AppOpenAd: Showing now");
    _isShowingAd = true;

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _appOpenAd?.show();
      });
    } catch (e) {
      debugPrint("⚠️ AppOpenAd: Exception while showing - $e");
      _isShowingAd = false;
    }
  }
}
