import 'dart:math' as math;

import 'package:applovin_max/applovin_max.dart' as applovin;
import 'package:applovin_max/applovin_max.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:qul_surah/ads/ad_model.dart';
import 'package:qul_surah/ads/adservice.dart';

enum AdLoadState { notLoaded, loading, loaded }

class GetAds extends ChangeNotifier {
  void updateUI(List<String> keys) {
    updateUI(keys);
  }

  bool loading = true;
  bool _appOpenAdLoading = false;

  applovin.MaxNativeAdViewController nativeAdViewController =
      applovin.MaxNativeAdViewController();

  bool isApplovinbannerloaded = false;

  onloading() async {
    loading = true;
    await Future.delayed(const Duration(milliseconds: 2000));
    loading = false;
    notifyListeners();
  }

  static AdRequest request = const AdRequest(
    keywords: <String>['foo', 'bar'],
    contentUrl: 'http://foo.com/bar.html',
    nonPersonalizedAds: true,
  );

  GetAds() {
    getAdIds();
  }

  void getAdIds() {
    print("Listening for AdMob Ad IDs...");
    DynamicAdsService().getAdIds().listen(
      (data) {
        if (data != null) {
          print('✅ ads ids loaded: $data');
          adIds = data;
        } else {
          print('⚠️ ads ids not loaded (null data)');
        }
      },
      onError: (error) {
        print("❌ Error while fetching AdMob IDs: $error");
      },
      onDone: () {
        print("AdMob IDs stream closed");
      },
    );

    print("Listening for AppLovin Ad IDs...");
    DynamicAdsService().getAppLovinAdIds().listen(
      (data) {
        if (data != null) {
          print('✅ AppLovin ids loaded: $data');
          appLovinIds = data;
          if (appLovinIds!.banner.status) {
            applovin.AppLovinMAX.createBanner(
              appLovinIds!.banner.adId,
              applovin.AdViewPosition.bottomCenter,
            );
            print("📢 AppLovin banner created at bottomCenter");
          }
        } else {
          print('⚠️ AppLovin ids not loaded (null data)');
        }
      },
      onError: (error) {
        print("❌ Error while fetching AppLovin IDs: $error");
      },
      onDone: () {
        print("AppLovin IDs stream closed");
      },
    );
  }

  DynamicAdIds? adIds;
  DynamicAppLovinAdIds? appLovinIds;
  AppOpenAd? openAd;
  NativeAd? nativeAd;
  InterstitialAd? startint;
  InterstitialAd? paperselectionint;
  InterstitialAd? msint;
  InterstitialAd? backint;
  int _numInterstitialLoadAttempts = 0;
  int maxFailedLoadAttempts = 3;
  final int _numOpenAdLoadAttempts = 0;

  void showopenad() {
    if (adIds != null && adIds!.openAd.status == true) {
      final adUnitId = adIds!.openAd.adId;

      debugPrint("App Open Ad called -> $adUnitId");

      AppOpenAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: AppOpenAdLoadCallback(
          onAdLoaded: (ad) {
            debugPrint("App Open Ad loaded successfully");
            ad.show();
          },
          onAdFailedToLoad: (error) async {
            debugPrint("App Open Ad failed to load: $error");
            await showAppLovinOpenAd(); // fallback to AppLovin
          },
        ),
      );
    } else {
      debugPrint("AdMob OpenAd disabled or not available, trying AppLovin...");
      showAppLovinOpenAd(); // fallback directly
    }
  }

  void showselectionint({required VoidCallback onAdDismissed}) {
    if (adIds != null && adIds!.selectInt.status) {
      final adUnitId = adIds!.selectInt.adId;

      InterstitialAd.load(
        adUnitId: adUnitId,
        request: request,
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            debugPrint('\n$ad admob paperselection InterstitialAd loaded');
            _numInterstitialLoadAttempts = 0;
            ad.setImmersiveMode(true);
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdShowedFullScreenContent: (InterstitialAd ad) => debugPrint(
                '\nadmob paperselection ad onAdShowedFullScreenContent.',
              ),
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                debugPrint('$ad onAdDismissedFullScreenContent.');
                ad.dispose();
                onAdDismissed();
              },
              onAdFailedToShowFullScreenContent:
                  (InterstitialAd ad, AdError error) {
                debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
                ad.dispose();
                AdRepository.instance.saveMissedAd(
                  "paperselection_interstitial",
                );
                load_applovin_inter();
                onAdDismissed();
              },
            );
            ad.show();
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint(
              '\nadmob paperselection InterstitialAd failed to load: $error.',
            );
            _numInterstitialLoadAttempts += 1;
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              showselectionint(onAdDismissed: onAdDismissed);
            } else {
              AdRepository.instance.saveMissedAd("paperselection_interstitial");
              load_applovin_inter();
              onAdDismissed();
            }
          },
        ),
      );
    } else {
      load_applovin_inter();
    }
  }

  RewardedAd? rewardedAd;

  // Session tracking for AI dressup rewarded ad
  bool _aiDressupRewardedAdShown = false;

  void createRewardedAd(VoidCallback afterAd, BuildContext context) {
    if (adIds != null && adIds!.rewardedAd.status) {
      RewardedAd.load(
        adUnitId: adIds!.rewardedAd.adId,
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            _numInterstitialLoadAttempts = 0;
            rewardedAd = ad;
            ad.setImmersiveMode(true); // optional

            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (ad) {
                ad.dispose();
              },
              onAdFailedToShowFullScreenContent: (ad, error) {
                ad.dispose();
                debugPrint('AdMob Rewarded failed to show: $error');
              },
            );

            ad.show(
              onUserEarnedReward: (ad, reward) {
                afterAd(); // ✅ Unlock content here
              },
            );
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('\nAdMob RewardedAd failed to load: $error');

            _numInterstitialLoadAttempts += 1;

            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              createRewardedAd(afterAd, context); // retry AdMob
            } else {
              load_applovin_inter(); // 👈 fallback to AppLovin interstitial
            }
          },
        ),
        request: request,
      );
    } else {
      load_applovin_inter(); // 👈 fallback if AdMob is disabled
    }
  }

  // Check if AI dressup rewarded ad has been shown in this session
  bool get aiDressupRewardedAdShown => _aiDressupRewardedAdShown;

  // Show rewarded ad for AI dressup editor (once per session)
  void showAiDressupRewardedAd({
    required VoidCallback onAdWatched,
    required VoidCallback onAdNotAvailable,
    required BuildContext context,
  }) {
    // If already shown in this session, navigate directly
    if (_aiDressupRewardedAdShown) {
      onAdWatched();
      return;
    }

    if (adIds != null && adIds!.rewardedAd.status) {
      RewardedAd.load(
        adUnitId: adIds!.rewardedAd.adId,
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            _numInterstitialLoadAttempts = 0;
            rewardedAd = ad;
            ad.setImmersiveMode(true);

            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (ad) {
                ad.dispose();
                rewardedAd = null;
              },
              onAdFailedToShowFullScreenContent: (ad, error) {
                ad.dispose();
                rewardedAd = null;
                debugPrint('AdMob Rewarded failed to show: $error');
                // Don't mark as shown - user didn't watch the ad
                onAdNotAvailable();
              },
            );

            ad.show(
              onUserEarnedReward: (ad, reward) {
                // Mark as shown and navigate
                _aiDressupRewardedAdShown = true;
                onAdWatched();
              },
            );
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('\nAdMob RewardedAd failed to load: $error');

            _numInterstitialLoadAttempts += 1;

            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              // Retry loading
              showAiDressupRewardedAd(
                onAdWatched: onAdWatched,
                onAdNotAvailable: onAdNotAvailable,
                context: context,
              );
            } else {
              // All retries failed, show not available message
              // Don't mark as shown - user didn't watch the ad
              onAdNotAvailable();
            }
          },
        ),
        request: request,
      );
    } else {
      // AdMob rewarded ad is disabled, show not available
      // Don't mark as shown - user didn't watch the ad
      onAdNotAvailable();
    }
  }

  // Reset session tracking (call this when app starts or session resets)
  void resetAiDressupRewardedAdSession() {
    _aiDressupRewardedAdShown = false;
  }

  void showstartint({required VoidCallback onAdDismissed}) {
    print('is it calling     ${adIds!.startInt.adId}');
    if (adIds != null && adIds!.startInt.status) {
      final adUnitId = adIds!.startInt.adId;

      InterstitialAd.load(
        adUnitId: 'ca-app-pub-3940256099942544/1033173712',
        request: request,
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            debugPrint('\n$ad admob start InterstitialAd loaded');
            _numInterstitialLoadAttempts = 0;
            ad.setImmersiveMode(true);
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdShowedFullScreenContent: (InterstitialAd ad) =>
                  debugPrint('\nadmob start ad onAdShowedFullScreenContent.'),
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                debugPrint('$ad onAdDismissedFullScreenContent.');
                ad.dispose();
                onAdDismissed();
              },
              onAdFailedToShowFullScreenContent:
                  (InterstitialAd ad, AdError error) {
                debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
                ad.dispose();
                AdRepository.instance.saveMissedAd("start_interstitial");
                load_applovin_inter();
                onAdDismissed();
              },
            );
            ad.show();
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('\nadmob start InterstitialAd failed to load: $error.');
            _numInterstitialLoadAttempts += 1;
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              showstartint(onAdDismissed: onAdDismissed);
            } else {
              AdRepository.instance.saveMissedAd("start_interstitial");
              load_applovin_inter();
              onAdDismissed();
            }
          },
        ),
      );
    } else {
      load_applovin_inter();
    }
  }

  void showAlbumInt({required VoidCallback onAdDismissed}) {
    if (adIds != null && adIds!.albumInt.status) {
      final adUnitId = adIds!.albumInt.adId;

      InterstitialAd.load(
        adUnitId: adUnitId,
        request: request,
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            debugPrint('\n$ad admob start InterstitialAd loaded');
            _numInterstitialLoadAttempts = 0;
            ad.setImmersiveMode(true);
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdShowedFullScreenContent: (InterstitialAd ad) =>
                  debugPrint('\nadmob start ad onAdShowedFullScreenContent.'),
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                debugPrint('$ad onAdDismissedFullScreenContent.');
                ad.dispose();
                onAdDismissed();
              },
              onAdFailedToShowFullScreenContent:
                  (InterstitialAd ad, AdError error) {
                debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
                ad.dispose();
                AdRepository.instance.saveMissedAd("start_interstitial");
                load_applovin_inter();
                onAdDismissed();
              },
            );
            ad.show();
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('\nadmob start InterstitialAd failed to load: $error.');
            _numInterstitialLoadAttempts += 1;
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              showAlbumInt(onAdDismissed: onAdDismissed);
            } else {
              AdRepository.instance.saveMissedAd("start_interstitial");
              load_applovin_inter();
              onAdDismissed();
            }
          },
        ),
      );
    } else {
      load_applovin_inter();
    }
  }

  void showbackint({required VoidCallback onAdDismissed}) {
    if (adIds != null && adIds!.backInt.status) {
      final adUnitId = adIds!.backInt.adId;

      InterstitialAd.load(
        adUnitId: adUnitId,
        request: request,
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            debugPrint('\n$ad admob back InterstitialAd loaded');
            _numInterstitialLoadAttempts = 0;
            ad.setImmersiveMode(true);
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                debugPrint('$ad onAdDismissedFullScreenContent.');
                ad.dispose();
                onAdDismissed();
              },
              onAdFailedToShowFullScreenContent:
                  (InterstitialAd ad, AdError error) {
                debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
                ad.dispose();
                AdRepository.instance.saveMissedAd("back_interstitial");
                onAdDismissed();
              },
            );
            ad.show();
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('\nadmob back InterstitialAd failed to load: $error.');
            _numInterstitialLoadAttempts += 1;
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              showbackint(onAdDismissed: onAdDismissed);
            } else {
              AdRepository.instance.saveMissedAd("back_interstitial");
              load_applovin_inter();
              onAdDismissed();
            }
          },
        ),
      );
    } else {
      load_applovin_inter();
    }
  }

  void showShareInt({required VoidCallback onAdDismissed}) {
    if (adIds != null && adIds!.shareInt.status) {
      final adUnitId = adIds!.shareInt.adId;

      InterstitialAd.load(
        adUnitId: adUnitId,
        request: request,
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            debugPrint('\n$ad admob back InterstitialAd loaded');
            _numInterstitialLoadAttempts = 0;
            ad.setImmersiveMode(true);
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                debugPrint('$ad onAdDismissedFullScreenContent.');
                ad.dispose();
                onAdDismissed();
              },
              onAdFailedToShowFullScreenContent:
                  (InterstitialAd ad, AdError error) {
                debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
                ad.dispose();
                AdRepository.instance.saveMissedAd("back_interstitial");
                onAdDismissed();
              },
            );
            ad.show();
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('\nadmob back InterstitialAd failed to load: $error.');
            _numInterstitialLoadAttempts += 1;
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempts) {
              showShareInt(onAdDismissed: onAdDismissed);
            } else {
              AdRepository.instance.saveMissedAd("back_interstitial");
              load_applovin_inter();
              onAdDismissed();
            }
          },
        ),
      );
    } else {
      load_applovin_inter();
    }
  }

  Future<void> showAppLovinOpenAd() async {
    // Check if AppLovin IDs exist and open ad status is true
    if (appLovinIds != null && appLovinIds!.openAd.status == true) {
      if (_appOpenAdLoading) {
        debugPrint(
          "📢 [AppLovin] App Open Ad is currently loading. Please wait.",
        );
        return;
      }

      final adUnitId = appLovinIds!.openAd.adId;

      // Start loading AppLovin Open Ad
      AppLovinMAX.loadAppOpenAd(adUnitId);
      await Future.delayed(const Duration(milliseconds: 1000));

      bool isReady = await AppLovinMAX.isAppOpenAdReady(adUnitId) ?? false;

      if (isReady) {
        debugPrint("📢 [AppLovin] Showing App Open Ad now.");
        AppLovinMAX.showAppOpenAd(adUnitId);
      } else {
        debugPrint("📢 [AppLovin] App Open Ad not ready, loading ad now.");
        _appOpenAdLoading = true;
        AppLovinMAX.loadAppOpenAd(adUnitId);
        await Future.delayed(const Duration(milliseconds: 500));
        AppLovinMAX.showAppOpenAd(adUnitId);
      }
    } else {
      debugPrint("⚠️ AppLovin Open Ad disabled or ID not available.");
    }
  }

  final String sdkkey =
      "_Ww8oST9a5haZOvv-W3SWVRkZn_r6EW5mQEXuihSoN1MnxFlRJCzpdhNPgCVwibf8qC0WuTJFVf0RwmtEyr2aX";

  final String _interstitial_ad_unit_id = "f749e9f50b0aab8b";

  var _isInitialized = false;
  var _interstitialLoadState = AdLoadState.notLoaded;
  var _interstitialRetryAttempt = 0;
  final _statusText = "";

  Future<void> initialize_applovin() async {
    debugPrint("initialize_applovin called");
    _isInitialized = true;
    final configuration = await applovin.AppLovinMAX.initialize(sdkkey);
    if (configuration != null) {
      _isInitialized = true;
      attachAdListeners();
    }
  }

  void attachAdListeners() {
    debugPrint("inside attachAdListeners");
    applovin.AppLovinMAX.setBannerListener(
      applovin.AdViewAdListener(
        onAdLoadedCallback: (ad) {
          isApplovinbannerloaded = true;
        },
        onAdLoadFailedCallback: (a, b) {
          isApplovinbannerloaded = false;
        },
        onAdClickedCallback: (a) {},
        onAdExpandedCallback: (a) {},
        onAdCollapsedCallback: (a) {},
      ),
    );

    applovin.AppLovinMAX.setInterstitialListener(
      applovin.InterstitialListener(
        onAdLoadedCallback: (ad) {
          _interstitialLoadState = AdLoadState.loaded;
          _interstitialRetryAttempt = 0;
        },
        onAdLoadFailedCallback: (adUnitId, error) {
          debugPrint("app lovin failed to load");
          _interstitialLoadState = AdLoadState.notLoaded;
          _interstitialRetryAttempt++;
          int retryDelay =
              math.pow(2, math.min(6, _interstitialRetryAttempt)).toInt();
          Future.delayed(Duration(milliseconds: retryDelay * 1000), () {
            debugPrint("\nDelayed called for applovin");
            applovin.AppLovinMAX.loadInterstitial(_interstitial_ad_unit_id);
          });
        },
        onAdDisplayedCallback: (ad) {},
        onAdDisplayFailedCallback: (ad, error) {
          _interstitialLoadState = AdLoadState.notLoaded;
        },
        onAdClickedCallback: (ad) {},
        onAdHiddenCallback: (ad) {
          _interstitialLoadState = AdLoadState.notLoaded;
        },
      ),
    );
  }

  bool isReady = false;

  void load_applovin_inter() async {
    if (appLovinIds != null && appLovinIds!.interstitial.status == true) {
      debugPrint("load_applovin_inter calledd");
      applovin.AppLovinMAX.loadInterstitial(_interstitial_ad_unit_id);

      for (int i = 0; i < 5; i++) {
        await Future.delayed(const Duration(seconds: 1));
        isReady = (await applovin.AppLovinMAX.isInterstitialReady(
              _interstitial_ad_unit_id,
            )) ??
            false;

        if (isReady) {
          debugPrint("✅ AppLovin interstitial ready, showing...");
          applovin.AppLovinMAX.showInterstitial(_interstitial_ad_unit_id);
          return;
        }
      }
      debugPrint("❌ AppLovin interstitial not ready after waiting");
    } else {
      debugPrint("⚠️ AppLovin interstitial disabled or IDs not found");
    }
  }
}

class AdRepository {
  AdRepository._privateConstructor();

  static final AdRepository instance = AdRepository._privateConstructor();

  final List<String> _missedAds = [];

  void saveMissedAd(String adType) {
    _missedAds.add(adType);
    debugPrint("💾 Saved missed ad: $adType");
  }

  List<String> get missedAds => List.unmodifiable(_missedAds);

  void clearMissedAds() {
    _missedAds.clear();
  }
}
