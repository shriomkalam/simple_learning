import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:staffin/app/routes/app_pages.dart';

class SignUpController extends GetxController {
  final getStorge = GetStorage();
  bool isLoanLoaded = false;

  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  // TextFields
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  bool canLogin = false.obs();
  bool showLoading = false.obs();
  bool hidePass = false.obs();
  bool hideConfPass = false.obs();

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
    name.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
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
    hidePass = bol;
    update();
  }

  void updateConfVisiblePass(bool bol) {
    hideConfPass = bol;
    update();
  }

  signUp() {
    // getStorge.write("id", 1);
    // getStorge.write("name", "Ripples Code");
    // Get.offAllNamed(Routes.HOME);
  }
}
