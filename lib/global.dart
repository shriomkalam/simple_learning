//Application Id

import 'dart:convert';
import 'dart:io';

// import 'package:customer_app/controllers/imageController.dart';
// import 'package:staffin/controllers/networkController.dart';
// import 'package:customer_app/models/company_list_model.dart';
// import 'package:customer_app/models/userModel.dart';
// import 'package:customer_app/utils/services/apihelper.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:device_info_plus_platform_interface/device_info_plus_platform_interface.dart';
// import 'package:firebase_analytics/firebase_analytics.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'modules/network_controller.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// ImageControlller imageController = Get.find<ImageControlller>();
NetworkController networkController = Get.find<NetworkController>();

// String languageCode;
// List<String> rtlLanguageCodeLList = [
//   'ar',
//   'arc',
//   'ckb',
//   'dv',
//   'fa',
//   'ha',
//   'he',
//   'khw',
//   'ks',
//   'ps',
//   'ur',
//   'uz_AF',
//   'yi'
// ];

// FirebaseAnalytics a;
// FirebaseAnalyticsObserver o;
bool isRTL = false;
dynamic generalPayload;
bool smaDone = false;
bool contactDone = false;
bool storageDone = false;
bool locationDone = false;
bool cameraDone = false;

String currencySymbol = '₹';
String appMode = "LIVE";

// APIHelper apiHelper = new APIHelper();

//SHared Preffrence
late SharedPreferences sp;
late SharedPreferences spCity;

String appId = Platform.isAndroid ? "SimpleLearnAndroid" : "SimpleLearnIOS";
// CurrentUser user = new CurrentUser();
AndroidDeviceInfo? androidInfo;
IosDeviceInfo? iosInfo;

//Api Header
Future<Map<String, String>> getApiHeaders(bool authorizationRequired) async {
  Map<String, String> apiHeader = new Map<String, String>();

  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin(); // < old, new below
  // DeviceInfoPlatform deviceInfo;
  Map<String, dynamic> deviceData = {};
  // print("##  ##  # # Variable initialized");
  // Error :  The method 'androidInfo' was called on null.

  if (Platform.isAndroid) {
    // print("##  ##  # # Platform is android");
    if (androidInfo == null) {
      androidInfo = await deviceInfo.androidInfo; // < old, new below
      // print("# # # J # # # inside null ");
      // // androidInfo = await deviceInfo.androidInfo();
      // print("##  ##  # # android info = ${androidInfo}");
    }
    deviceData = {
      "deviceModel": androidInfo!.model,
      "deviceManufacturer": androidInfo!.manufacturer,
      // "deviceId": androidInfo.androidId,   // < old, new below
      "deviceId": androidInfo!.id,
      // "fcmToken": await FirebaseMessaging.instance.getToken(),
      // "appVersion": appVersion,
      // "deviceLocation": null,
      //await getCurrentLocation(),
      //"playerId": status.userId.toString()q
    };
    // print("# # #  ## printing device info");
    // // print("##  ##  # # Device Data ${androidInfo.model}");
    // print("##  ##  # # Device Data ${androidInfo.manufacturer}");
    // print("##  ##  # # Device Data ${androidInfo.id}");
    // print("##  ##  # # Device Data ${androidInfo.model}");
    // print(
    //     "##  ##  # # Device Data ${await FirebaseMessaging.instance.getToken()}");
  } else if (Platform.isIOS) {
    if (iosInfo == null) {
      iosInfo = await deviceInfo.iosInfo; // < old, new below
      // iosInfo = await deviceInfo.iosInfo();
    }
    deviceData = {
      "deviceModel": iosInfo!.model,
      "deviceManufacturer": "Apple",
      "deviceId": iosInfo!.identifierForVendor,
      // "fcmToken": await FirebaseMessaging.instance.getToken(),
      // "appVersion": appVersion,
      // "deviceLocation": null, //await getCurrentLocation(),
      // "playerId": status.userId.toString()
    };
  } else {
    print("##  ##  # # DEvice not detected");
  }

  // if (authorizationRequired) {
  //   sp = await SharedPreferences.getInstance();
  //   if (sp.getString("currentUser") != null) {
  //     CurrentUser currentUser =
  //         CurrentUser.fromJson(json.decode(sp.getString("currentUser")));
  //     print("Session token: ${currentUser.sessionToken}");
  //     apiHeader.addAll({"Authorization": currentUser.sessionToken});
  //   } else {
  //     apiHeader.addAll({"Authorization": appId});
  //   }
  // } else {
  //   apiHeader.addAll({"Authorization": appId});
  // }
  //fcmToken = await FirebaseMessaging.instance.getToken();
  apiHeader.addAll({"Content-Type": "application/json"});
  apiHeader.addAll({"Accept": "application/json"});
  apiHeader.addAll({"DeviceInfo": json.encode(deviceData)});
  print(apiHeader);
  return apiHeader;
}

void hideLoader() {
  Get.back();
}

//for user data  store in SharedPreferences data
// saveUser(CurrentUser user) async {
//   try {
//     sp = await SharedPreferences.getInstance();
//     await sp.setString('currentUser', json.encode(user.toJson()));
//     print("sucess");
//   } catch (e) {
//     print("Exception - gloabl.dart - saveUser():" + e.toString());
//   }
// }

// saveCompany() async {
//   try {
//     spCity = await SharedPreferences.getInstance();
//     spCity.setStringList('companyCategoryList', companyNameText);
//   } catch (err) {
//     print("Exception - gloabl.dart - saveCompany():" + err.toString());
//   }
// }

// Future exitAppDialog() async {
//   try {
//     showCupertinoDialog(
//         context: Get.context,
//         builder: (BuildContext context) {
//           return Theme(
//             data: ThemeData(dialogBackgroundColor: Colors.white),
//             child: CupertinoAlertDialog(
//               title: Text(
//                 AppLocalizations.of(context).lbl_exit_app,
//               ),
//               content: Text(
//                 AppLocalizations.of(context).lbl_you_want_exit_app,
//               ),
//               actions: <Widget>[
//                 CupertinoDialogAction(
//                   child: Text(
//                     AppLocalizations.of(context).lbl_cancel,
//                     style: TextStyle(color: Colors.red),
//                   ),
//                   onPressed: () {
//                     // Dismiss the dialog but don't
//                     // dismiss the swiped item
//                     return Navigator.of(context).pop(false);
//                   },
//                 ),
//                 CupertinoDialogAction(
//                   child: Text(
//                     AppLocalizations.of(context).lbl_exit,
//                   ),
//                   onPressed: () async {
//                     exit(0);
//                   },
//                 ),
//               ],
//             ),
//           );
//         });
//   } catch (e) {
//     print('Exception - gloabl.dart - exitAppDialog(): ' + e.toString());
//   }
// }

showSnackBar(String title, String text, {required Duration duration}) {
  return Get.snackbar(title, text,
      dismissDirection: DismissDirection.horizontal,
      showProgressIndicator: false, onTap: (snack) {
    showSnackBar(
      "App is Developed by 😉",
      "Dhruv Soni ✨ @dhruvcodes.log ",
      duration: Duration(seconds: 3),
    );
  },
      isDismissible: true,
      duration: duration != null ? duration : Duration(seconds: 2),
      snackPosition: SnackPosition.BOTTOM);
}

showOnlyLoaderDialog(context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Center(
          child: CircularProgressIndicator(),
          //     LoadingAnimationWidget.discreteCircle(
          //   color: Theme.of(context).primaryColor,
          //   // leftDotColor: const Color(0xFF1A1A3F),
          //   // rightDotColor: const Color(0xFFEA3799),
          //   size: 40,
          // ),
        ),
      );
    },
  );
}

Future<bool> checkConnectivity() async {
  try {
    bool isConnected;
    var _connectivity = await (Connectivity().checkConnectivity());
    if (_connectivity == ConnectivityResult.mobile) {
      isConnected = true;
    } else if (_connectivity == ConnectivityResult.wifi) {
      isConnected = true;
    } else {
      isConnected = false;
    }

    if (isConnected) {
      try {
        final result = await InternetAddress.lookup('google.com');
        if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
          isConnected = true;
        }
      } on SocketException catch (_) {
        isConnected = false;
        print(' gloabl.dart -checkConnectivity() - ');
      }
    }

    return isConnected;
  } catch (e) {
    print('Exception - gloabl.dart - checkConnectivity(): ' + e.toString());
  }
  return false;
}

//For Network controller
Future<bool> checkBody() async {
  bool result;
  try {
    if (networkController.connectionStatus.value != 0) {
      result = true;
    } else {
      // Get.to(() => NetWorkErrorWidget(
      //       a: a,
      //       o: o,
      //     ));
      Get.snackbar(
        'Warning', 'No internet connection',
        snackPosition: SnackPosition.BOTTOM,
        messageText: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Icon(
              Icons.signal_wifi_off,
              color: Colors.white,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                ),
                child: Text(
                  'No internet available',
                  textAlign: TextAlign.start,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                if (networkController.connectionStatus.value != 0) {
                  Get.back();
                }
              },
              child: Container(
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(color: Colors.white),
                height: 30,
                width: 55,
                child: Center(
                  child: Text(
                    'Retry',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ),
            )
          ],
        ),
        duration: Duration(days: 1),
        backgroundColor: Colors.blue,
        colorText: Colors.white,
        // isDismissible: false
      );
      // showSnackBar('Warning', 'No internet available', duration: Duration(days: 1));

      result = false;
    }

    return result;
  } catch (e) {
    print("Exception - gloabl.dart - checkBody():" + e.toString());
    return false;
  }
}
