import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_pages.dart';

class DialogController extends GetxController {
  final getStorge = GetStorage();
  @override
  void onInit() {
    super.onInit();
  }

  // create some values
  Color _pickerColor = Color(0xff443a49).obs();
  Color _currentColor = Color(0xff443a49).obs();

  void updatePickerColor(Color nc) {
    _pickerColor = nc;
    update();
  }

  void updateCurrentColor(Color nc) {
    _currentColor = nc;
    update();
  }

  Color get getPickerColor => _pickerColor;
  Color get getCurrentColor => _currentColor;

  // ValueChanged<Color> callback
  void changeColor(Color color) {
    _pickerColor = color;
    update();
  }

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
