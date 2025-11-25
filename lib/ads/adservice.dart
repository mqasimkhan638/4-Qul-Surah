import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qul_surah/ads/ad_model.dart';

class DynamicAdsService {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  Stream<DynamicAdIds?> getAdIds() {
    return firestore.collection('ADS').doc('Admob').snapshots().map((event) =>
        event.data() == null ? null : DynamicAdIds.fromMap(event.data()!));
  }

  Stream<DynamicAppLovinAdIds?> getAppLovinAdIds() {
    return firestore.collection('ADS').doc('Applovin').snapshots().map(
        (event) => event.data() == null
            ? null
            : DynamicAppLovinAdIds.fromMap(event.data()!));
  }
}
