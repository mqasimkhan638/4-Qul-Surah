

class AdIdModel {
  String adId;
  bool status;

  AdIdModel({required this.adId, required this.status});
}

// 🔒 Safe parsing helpers
String _safeString(Map<String, dynamic> map, String key) {
  final value = map[key];
  if (value == null) {
    print("⚠️ Missing Firestore field: $key");
    return "";
  }
  return value.toString();
}

bool _safeBool(Map<String, dynamic> map, String key) {
  final value = map[key];
  if (value == null) {
    print("⚠️ Missing Firestore bool: $key → defaulting to false");
    return false;
  }
  return value == true;
}

/// ✅ AdMob Dynamic IDs
class DynamicAdIds {
  AdIdModel albumInt;
  AdIdModel backInt;
  AdIdModel banner;
  AdIdModel openAd;
  AdIdModel rewardedAd;
  AdIdModel selectInt;
  AdIdModel shareInt;
  AdIdModel startInt;

  DynamicAdIds({
    required this.albumInt,
    required this.backInt,
    required this.banner,
    required this.openAd,
    required this.rewardedAd,
    required this.selectInt,
    required this.shareInt,
    required this.startInt,
  });

  factory DynamicAdIds.fromMap(Map<String, dynamic> map) {
    print("📥 Firestore → DynamicAdIds.fromMap(): $map");
    return DynamicAdIds(
      albumInt: AdIdModel(
        adId: _safeString(map, 'AlbumInt_ID'),
        status: _safeBool(map, 'AlbumInt_Status'),
      ),
      backInt: AdIdModel(
        adId: _safeString(map, 'BackInt_ID'),
        status: _safeBool(map, 'BackInt_Status'),
      ),
      banner: AdIdModel(
        adId: _safeString(map, 'Banner_ID'),
        status: _safeBool(map, 'Banner_Status'),
      ),
      openAd: AdIdModel(
        adId: _safeString(map, 'OpenAd_ID'),
        status: _safeBool(map, 'OpenAd_Status'),
      ),
      rewardedAd: AdIdModel(
        adId: _safeString(map, 'RewardedAd_ID'),
        status: _safeBool(map, 'RewardedAd_Status'),
      ),
      selectInt: AdIdModel(
        adId: _safeString(map, 'SelectInt_ID'),
        status: _safeBool(map, 'SelectInt_Status'),
      ),
      shareInt: AdIdModel(
        adId: _safeString(map, 'ShareInt_ID'),
        status: _safeBool(map, 'ShareInt_Status'),
      ),
      startInt: AdIdModel(
        adId: _safeString(map, 'StartInt_ID'),
        status: _safeBool(map, 'StartInt_Status'),
      ),
    );
  }
}

/// ✅ AppLovin Dynamic IDs
class DynamicAppLovinAdIds {
  AdIdModel banner;
  AdIdModel interstitial;
  AdIdModel openAd;
  AdIdModel rewardedAd;

  DynamicAppLovinAdIds({
    required this.banner,
    required this.interstitial,
    required this.openAd,
    required this.rewardedAd,
  });

  factory DynamicAppLovinAdIds.fromMap(Map<String, dynamic> map) {
    print("📥 Firestore → DynamicAppLovinAdIds.fromMap(): $map");
    return DynamicAppLovinAdIds(
      banner: AdIdModel(
        adId: _safeString(map, 'Banner_ID'),
        status: _safeBool(map, 'Banner_Status'),
      ),
      interstitial: AdIdModel(
        adId: _safeString(map, 'Interstitial_ID'),
        status: _safeBool(map, 'Interstitial_Status'),
      ),
      openAd: AdIdModel(
        adId: _safeString(map, 'OpenAd_ID'),
        status: _safeBool(map, 'OpenAd_Status'),
      ),
      rewardedAd: AdIdModel(
        adId: _safeString(map, 'RewardedAd_ID'),
        status: _safeBool(map, 'RewardedAd_Status'),
      ),
    );
  }
}
