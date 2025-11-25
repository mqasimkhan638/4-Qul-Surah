import 'package:applovin_max/applovin_max.dart';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:qul_surah/ads/adscontroller.dart';
import 'package:qul_surah/ads/purchase_controller.dart';

class bannerwidget extends StatefulWidget {
  const bannerwidget({super.key});

  @override
  State<bannerwidget> createState() => _bannerwidgetState();
}

class _bannerwidgetState extends State<bannerwidget> {
  BannerAd? bannerAd;
  bool isBannerLoaded = false;
  late GetAds adpro;

  @override
  void initState() {
    super.initState();
    createBanner();
  }

  void createBanner() async {
    adpro = Provider.of<GetAds>(context, listen: false);

    if (adpro.adIds != null && adpro.adIds!.banner.status) {
      debugPrint("Creating Banner Ad: ${adpro.adIds!.banner.adId}");

      bannerAd = BannerAd(
        size: AdSize.banner,
        adUnitId: "ca-app-pub-3940256099942544/9214589741",
        //adUnitId: adpro.adIds!.banner.adId,

        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (_) {
            debugPrint("✅ Banner Ad Loaded Successfully");
            setState(() => isBannerLoaded = true);
          },
          onAdFailedToLoad: (ad, error) {
            debugPrint("❌ Failed to Load Banner Ad: $error");
            ad.dispose();
            setState(() => isBannerLoaded = false);
          },
        ),
      );

      bannerAd!.load();
    } else {
      debugPrint("⚠️ No AdMob Banner Ad ID Found");
    }
  }

  @override
  Widget build(BuildContext context) {
    final ads = Provider.of<GetAds>(context, listen: false);
    final purchase = Provider.of<PurchaseController>(context);
    double h = MediaQuery.of(context).size.height;

    if (purchase.purchased) {
      return const SizedBox.shrink();
    }

    Widget fallbackAdBox = Container(
      height: h * 0.08,
      color: Colors.white,
      alignment: Alignment.center,
      child: const Text(
        "Advertisement",
        style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500),
      ),
    );

    return Container(
      height: h * 0.072,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFDE9B00), // 👈 thin grey separator line
            width: 3.0,
          ),
        ),
      ),
      alignment: Alignment.center,
      child: isBannerLoaded
          ? AdWidget(ad: bannerAd!)
          : (ads.appLovinIds != null && ads.appLovinIds!.banner.status)
              ? MaxAdView(
                  adUnitId: ads.appLovinIds!.banner.adId,
                  adFormat: AdFormat.banner,
                )
              : fallbackAdBox,
    );
  }

  @override
  void dispose() {
    bannerAd?.dispose();
    super.dispose();
  }
}
