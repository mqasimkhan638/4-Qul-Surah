import 'dart:developer';

import 'package:flutter/material.dart';

class PurchaseController with ChangeNotifier {
  bool purchased = false;
  // bool markingschemepurchased = false;
  PurchaseController() {
    debugPrint("working");
  }

  purchase() {
    log("purchased...................................................");
    purchased = true;
    notifyListeners();
  }


}
