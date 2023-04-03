import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../routes/app_pages.dart';
import '../../apiHelper.dart';

class QuickAddController extends GetxController {
  final getStorge = GetStorage();
  TextEditingController name = TextEditingController();
  bool canLogin = false.obs();
  String token = "";
  bool showLoading = false.obs();
  GlobalKey<FormState> CheckDetailsFormKey = GlobalKey<FormState>();
  bool canSendData = false.obs();
  List _items = [].obs();

  void setQuickAddList(List lst) {
    _items = lst.obs();
    update();
  }

  @override
  void onInit() {
    token = getStorge.read("token");
    super.onInit();
    // ApiHelper.getQuickType(token);
  }

  void updateLoding(bool bol) {
    showLoading = bol;
    update();
  }

  void updateName(String foo) {
    name.text = foo;
    update();
  }

  void checkDetails() {
    showLoading = true;
    update();
    final isValid = CheckDetailsFormKey.currentState!.validate();
    print("====> validation ");
    print(isValid);
    canSendData = isValid;
    if (isValid) {
      // if(password.text.toString().trim() == confirmPassword.text.toString().trim()){

      // }
      return;
    }
    CheckDetailsFormKey.currentState!.save();
    showLoading = false;
    update();
  }

  List get getItemList => _items;

  // create some values
  // Color _pickerColor = Color(0xff443a49).obs();
  // Color _currentColor = Color(0xff443a49).obs();

  // void updatePickerColor(Color nc) {
  //   _pickerColor = nc;
  //   update();
  // }

  // void updateCurrentColor(Color nc) {
  //   _currentColor = nc;
  //   update();
  // }

  // Color get getPickerColor => _pickerColor;
  // Color get getCurrentColor => _currentColor;

  // // ValueChanged<Color> callback
  // void changeColor(Color color) {
  //   _pickerColor = color;
  //   update();
  // }

  // @override
  // void onReady() {
  //   super.onReady();
  //   Future.delayed(const Duration(seconds: 1), () {
  //     if (getStorge.read("id") != null) {
  //       // Get.offAllNamed(Routes.HOME);
  //       Get.put(BottomNavController());
  //       Get.off(BottomNavScreen(pageIndex: 0));
  //     } else {
  //       // Get.offAllNamed(Routes.LOGIN);
  //       Get.offAllNamed(Routes.INTRODUCTION);
  //     }
  //   });
  // }

  @override
  void onClose() {
    super.onClose();
  }
}
