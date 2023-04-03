//flutter
// ignore_for_file: cancel_subscriptions

import 'dart:async';
import 'dart:math';
//packages
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../global.dart' as global;
import 'package:get/get.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NetworkController extends GetxController {
  //** variables
  var connectionStatus = 0.obs;
  //** objects
  final Connectivity _connectivity = Connectivity();
  // ignore: unused_field
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  @override
  void onInit() {
    super.onInit();
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(updateConnectivity);
  }

  Future<void> initConnectivity() async {
    // ConnectivityResult result = ;
    var result;
    try {
      result = await (Connectivity().checkConnectivity());
    } catch (e) {
      print("Exception - networkController.dart - initConnectivity():" +
          e.toString());
    }
    return updateConnectivity(result);
  }

  updateConnectivity(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.wifi:
        connectionStatus.value = 1;
        break;
      case ConnectivityResult.mobile:
        connectionStatus.value = 2;
        break;
      case ConnectivityResult.none:
        connectionStatus.value = 0;
        global.showSnackBar(
            duration: Duration(microseconds: 100),
            "Network Error",
            "No Internet");
        break;

      default:
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
