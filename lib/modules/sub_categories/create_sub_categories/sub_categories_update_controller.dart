import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simple_learning/modules/home/home_controller.dart';

import '../../../global.dart' as global;
// import 'package:staffin/app/global.dart';
// import 'package:staffin/app/routes/app_pages.dart';

// import '../../../global.dart';
// import '../employees/add_employee/add_employee_page1.dart';

class SubCategoriesUpdateController extends GetxController {
  final getStorge = GetStorage();
  String token = "";
  var catList = Get.put(HomeController());
  List<String> categoriesList = <String>[];
  List<String> categoriesRootIdList = <String>[];
  String catToSend = "".obs();
  String subCatToSend = "".obs();
  String colorToSend = "".obs();
  TextEditingController subCatController = TextEditingController();
  // TextEditingController keywordController = TextEditingController();
  bool showLoading = false;
  GlobalKey<FormState> CheckDetailsFormKey = GlobalKey<FormState>();
  bool canSendData = false.obs();
  // List<String> keywordsList = <String>[].obs;

  List<String> _keywordsList = [];
  // List<String> _myListCustom = [];

  List<String> get getKeywordsList => _keywordsList;

  void setKeywordList(List<String> lst) {
    _keywordsList = lst;
    update();
  }

  void setCategory(String cat) {
    catToSend = cat;
    print("Category changed to $catToSend");
    update();
  }

  // void updateSubCategory(String catName, String catColor, List<String> catkeywords, String cId){
  //   // for (int i = 0; i < Get.find<HomeController>().getItem.length; i++) {
  //   //   categoriesList.add(Get.find<HomeController>().getItem[i].name);
  //   //   // categoriesRootIdList.add(Get.find<HomeController>().getItem[i]._id);
  //   // }
  //   categoriesList.forEach((element) {
  //     if(element)
  //   })
  //   update();
  // }

  void clearKeywords() {
    _keywordsList = [];
    update();
  }

  // List<String> createKeywordList() {
  //   if (keywordController.text.isEmpty) {
  //     return <String>[""];
  //   } else {
  //     keywordsList = keywordController.text.toString().split(" ");
  //     update();
  //     return keywordsList;
  //   }
  // }

  void setSubCategory(String cat) {
    subCatToSend = cat;
    print("Sub Category changed to $subCatToSend");
    update();
  }

  void setColor(String cat) {
    colorToSend = cat;
    print("Color changed to $colorToSend");
    update();
  }

  @override
  void onInit() {
    token = getStorge.read("token");
    super.onInit();
    getCatList();
    if (categoriesList.isNotEmpty) {
      catToSend = categoriesList[0];
    } else {
      global.showSnackBar(
          "No Category Found", "Please Add some categories first",
          duration: Duration(seconds: 1));
      Get.back();
    }
    update();
  }

  void updateLoding(bool bol) {
    showLoading = bol;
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

  // create some values
  Color _pickerColor = Color(0xff443a49).obs();
  Color _currentColor = Color(0xff443a49).obs();

  void updatePickerColor(Color nc) {
    _pickerColor = nc;
    update();
  }

  void getCatList() {
    for (int i = 0; i < Get.find<HomeController>().getItem.length; i++) {
      categoriesList.add(Get.find<HomeController>().getItem[i].name);
      // categoriesRootIdList.add(Get.find<HomeController>().getItem[i]._id);
    }
    update();
  }

  void updateCurrentColor(Color nc) {
    _currentColor = nc;
    update();
  }

  String get getSubCat => subCatToSend;
  String get getCol => colorToSend;
  String get getCat => catToSend;
  Color get getPickerColor => _pickerColor;
  Color get getCurrentColor => _currentColor;
  List<String> get getCatItem => categoriesList;
  String get getToken => token;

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
