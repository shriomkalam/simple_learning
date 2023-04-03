import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:staffin/app/global.dart';
// import 'package:staffin/app/routes/app_pages.dart';

import '../../global.dart';
import '../../models/subCategoryModel.dart';
// import '../employees/add_employee/add_employee_page1.dart';

class ViewSubCategoriesController extends GetxController {
  // final getStorge = GetStorage();
  List<SubCategory> _subCategoryList = <SubCategory>[].obs;
  List<SubCategory> _subCategoryFilteredList = <SubCategory>[].obs;

  String _categoryHeading = "".obs();
  String _categoryId = "".obs();
  final getStorge = GetStorage();

  bool _isHighlighted = false;
  bool get getIsHighLighted => _isHighlighted;
  String _highlighThis = "";
  String get getHighlightedItem => _highlighThis;

  void highlightThis(String id) {
    _highlighThis = id;
    update();
  }

  void highlightNone() {
    _highlighThis = "";
    update();
  }

  void highlightTrue() {
    // print("Highlight $_isHighlighted");
    _isHighlighted = true;
    update();
  }

  void highlightFalse() {
    // print("Highlight $_isHighlighted");
    _isHighlighted = false;
    update();
  }

  var _token = "";
  @override
  void onInit() async {
    super.onInit();
    _token = getStorge.read("token");
    // await getCategoryList();

    // filterItemList("");
    update();
  }

  void updateItem(SubCategory item) {
    _subCategoryList.forEach((element) {
      if (element.id == item.id) {
        element.name = item.name;
        element.keywords = item.keywords;
        element.styles = item.styles;
      }
    });

    _subCategoryFilteredList.forEach((element) {
      if (element.id == item.id) {
        element.name = item.name;
        element.keywords = item.keywords;
        element.styles = item.styles;
      }
    });

    update();
  }

  void removeItem(String id) {
    // _items.removeWhere((element) {
    //   element.id == id;
    // });
    _subCategoryList.removeWhere((element) => element.id == id);
    _subCategoryFilteredList.removeWhere((element) => element.id == id);
    update();
  }

  void setCategoryHeading(String cat) {
    _categoryHeading = cat;
    update();
  }

  String get getCategoryHeading => _categoryHeading;

  void setCategoryId(String cat) {
    _categoryId = cat;
    update();
  }

  String get getCategoryId => _categoryId;

  void updateList(List<SubCategory> lst) {
    _subCategoryList = [];
    _subCategoryList = lst.obs();

    _subCategoryFilteredList = _subCategoryList;
    update();
  }

  void filterList(String keyword) {
    _subCategoryFilteredList = [];
    _subCategoryList.forEach((element) {
      if (keyword == "" || keyword == null) {
        _subCategoryFilteredList = _subCategoryList;
      } else if (element.keywords!.contains(keyword)) {
        _subCategoryFilteredList.add(element);
      } else if (element.name!.contains(keyword)) {
        _subCategoryFilteredList.add(element);
      }
    });
    update();
  }

  List<SubCategory> get subCategoryList => _subCategoryList;
  List<SubCategory> get subCategoryFilteredList => _subCategoryFilteredList;
  String get token => _token;

  // var name = "";
  // @override
  // void onInit() {
  //   super.onInit();
  //   // name = getStorge.read("name");
  // }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
