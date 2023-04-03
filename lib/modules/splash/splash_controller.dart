import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_pages.dart';
import '../bottomNav/bottom_nav_controller.dart';
import '../bottomNav/bottom_nav_screen.dart';

class SplashController extends GetxController {
  final getStorge = GetStorage();
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(seconds: 1), () {
      if (getStorge.read("token") != null) {
        // Get.offAllNamed(Routes.HOME);
        Get.put(BottomNavController());
        Get.off(BottomNavScreen(pageIndex: 0));
      } else {
        // Get.offAllNamed(Routes.LOGIN);
        Get.offAllNamed(Routes.INTRODUCTION);
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
  }
}
