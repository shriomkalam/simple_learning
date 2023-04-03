import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../routes/app_pages.dart';
import '../bottomNav/bottom_nav_controller.dart';
import '../bottomNav/bottom_nav_screen.dart';
// import 'package:staffin/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final getStorge = GetStorage();
  bool isLoanLoaded = false;
  // @override
  // void onInit() {
  //   isLoanLoaded = false;
  //   super.onInit();
  //   isLoanLoaded = true;
  // }

  // @override
  // void onReady() {
  //   super.onReady();
  // }

  // @override
  // void onClose() {
  //   super.onClose();
  // }

  // login() {
  //   getStorge.write("id", 1);
  //   getStorge.write("name", "Ripples Code");
  //   // Get.offAllNamed(Routes.HOME);
  //   Get.put(BottomNavController());
  //   Get.off(BottomNavScreen(pageIndex: 0));
  // }

  // logout() {
  //   getStorge.erase();
  //   Get.offAllNamed(Routes.LOGIN);
  // }

  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  // TextFields
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  bool canLogin = false.obs();
  bool showLoading = false.obs();
  bool hidePass = false.obs();

  @override
  void onInit() {
    isLoanLoaded = false;
    super.onInit();
    isLoanLoaded = true;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    // email.dispose();
    // password.dispose();
    super.onClose();
  }

  void checkLogin() {
    showLoading = true;
    update();
    final isValid = loginFormKey.currentState!.validate();
    print("====> validation ");
    // print(isValid);
    canLogin = isValid;
    if (isValid) {
      // if(password.text.toString().trim() == confirmPassword.text.toString().trim()){

      // }
      return;
    }
    loginFormKey.currentState!.save();

    showLoading = false;
    update();
  }

  void updateLoding(bool bol) {
    showLoading = bol;
    update();
  }

  void updateVisiblePass(bool bol) {
    hidePass = bol.obs();
    update();
  }

  signUp() {
    // getStorge.write("id", 1);
    // getStorge.write("name", "Ripples Code");
    // Get.offAllNamed(Routes.HOME);
  }
}
