import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_pages.dart';

class CreateaCategoriesController extends GetxController {
  final getStorge = GetStorage();
  GlobalKey<FormState> CheckDetailsFormKey = GlobalKey<FormState>();
  TextEditingController catController = TextEditingController();
  // TextEditingController keywordController = TextEditingController();
  bool showLoading = false;
  String token = "";
  String catToSend = "".obs();
  bool canSendData = false.obs();
  String colorToSend = "".obs();
  // List<String> keywordsList = <String>[].obs;

  List<String> _keywordsList = [];
  // List<String> _myListCustom = [];

  List<String> get getKeywordsList => _keywordsList;
  void setKeywordList(List<String> lst) {
    _keywordsList = lst;
    update();
  }
  // List<String> get myListCustom => _myListCustom;

  @override
  void onInit() {
    token = getStorge.read("token");
    print("User Token: $token");
    super.onInit();
  }

  void clearKeywords() {
    _keywordsList = [];
    update();
  }

  // void createKeywordList() {
  //   _keywordsList.forEach((element) {
  //     print(element);
  //   });
  //   // return _keywordsList;

  //   // if (keywordController.text.isEmpty) {
  //   //   return <String>[""];
  //   // } else {
  //   //   keywordsList = keywordController.text.toString().split(" ");
  //   //   update();
  //   //   return keywordsList;
  //   // }
  // }

  void setCategory(String cat) {
    catToSend = cat;
    print("Category changed to $catToSend");
    update();
  }

  // create some values
  Color _pickerColor = Color(0xff443a49).obs();
  Color _currentColor = Color(0xff443a49).obs();

  void updatePickerColor(Color nc) {
    _pickerColor = nc;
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

  void updateCurrentColor(Color nc) {
    _currentColor = nc;
    update();
  }

  Color get getPickerColor => _pickerColor;
  Color get getCurrentColor => _currentColor;
  String get getCat => catToSend;
  String get getToken => token;
  String get getCol => colorToSend;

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
