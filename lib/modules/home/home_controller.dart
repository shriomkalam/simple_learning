import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simple_learning/apiHelper.dart';
// import 'package:staffin/app/global.dart';
// import 'package:staffin/app/routes/app_pages.dart';
import '../../global.dart' as global;

import '../../global.dart';
import '../../models/categoryModel.dart';
import '../../models/getAllCategoriesModel.dart';
import '../employees/add_employee/add_employee_page1.dart';
import '../network_controller.dart';

class HomeController extends GetxController {
  var network = Get.put(NetworkController());
  final getStorge = GetStorage();
  var token = "";
  @override
  void onInit() async {
    super.onInit();
    token = getStorge.read("token");
    await getCategoryList();

    // filterItemList("");
    update();
  }

  // final List<Color> _colors = [
  //   Colors.blue,
  //   Colors.purple.shade700,
  //   Colors.black,
  //   Colors.red.shade700,
  //   Colors.green.shade700,
  //   Colors.black,
  //   // Icons.person,
  //   // Icons.celebration,
  //   // Icons.book,
  // ].obs();

  // final List _items = [
  //   {"name": "Sales", "color": Colors.blue, "type": "cat"},
  //   {"name": "Books", "color": Colors.purple.shade700, "type": "dia"},
  //   {"name": "Technology", "color": Colors.black, "type": "dia"},
  //   {"name": "Class 12", "color": Colors.red.shade700, "type": "dia"},
  //   {"name": "Category 1", "color": Colors.green.shade700, "type": "cat"},
  //   {"name": "Category 2", "color": Colors.black, "type": "cat"},
  //   {"name": "Technology", "color": Colors.black, "type": "dia"},
  //   {"name": "Class 12", "color": Colors.red.shade700, "type": "dia"},
  //   {"name": "Category 1", "color": Colors.green.shade700, "type": "cat"},
  //   {"name": "Category 2", "color": Colors.black, "type": "cat"},
  // ].obs();

  List<Category> _items = [];

  List<Category> _filteredItemList = [];

  RxString _onClicked = "all".obs;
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

  void changeOnClick(String f) {
    _onClicked = f.obs;
    update();
  }

  void removeItem(String id) {
    // _items.removeWhere((element) {
    //   element.id == id;
    // });
    _items.removeWhere((element) => element.id == id);
    _filteredItemList.removeWhere((element) => element.id == id);
    update();
  }

  void filterItemList(String i) async {
    if (i == "" || i == null) {
      _filteredItemList = _items;
    }
    GetAllCategories res = await ApiHelper.fetchSearchList(i, token);
    if (res.data!.record!.toList().isEmpty) {
      _filteredItemList = [];
    }
    for (int i = 0; i < res.data!.record!.toList().length; i++) {
      Category item = Category.fromJson(res.data!.record![i].toJson());
      // print(item.name.toString());
      // print(item.keywords![0].toString());
      // print(item.styles![0].value.toString());
      // print(item.keywords![0].toString());
      // item.keywords!.forEach((element) {
      //   print(element);
      // });
      // print("Adding Item: ${item.name}");
      _filteredItemList.add(item);
    }
    update();
  }

  Future<void> getCategoryList() async {
    // await global.checkBody().then((value) {
    //   if (value) {
    GetAllCategories res = await ApiHelper.getAllCategories(token);

    // print(jsonEncode(res.data!.record!).toString());
    // _items = res.data!.record!.toList();
    for (int i = 0; i < res.data!.record!.toList().length; i++) {
      // Category item = Category.fromJson(jsonEncode(res.data!.record![i]));
      // print(res.data!.record![i].name.toString());
      // print(res.data!.record![i].keywords.toString());
      // print(res.data!.record![i].styles.toString());
      Category item = Category.fromJson(res.data!.record![i].toJson());
      // print(item.name.toString());
      // print(item.keywords![0].toString());
      // print(item.styles![0].value.toString());
      // print(item.keywords![0].toString());
      // item.keywords!.forEach((element) {
      //   print(element);
      // });
      _items.add(item);
    }
    update();

    // print(res.data!.record![1].name);
    //   }
    // });
    // ApiHelper.getAllCategories(token);
  }

  void updateItem(Category item) {
    _items.forEach((element) {
      print("=====> Updating Category");
      if (element.id == item.id) {
        element.name = item.name;
        element.keywords = item.keywords;
        element.styles = item.styles;
        print(element.name);
        print(element.keywords);
        print(element.styles![0].key);
        print(element.styles![0].value);
        print(element.styles![1].key);
        print(element.styles![1].value);
      }
    });

    _filteredItemList.forEach((element) {
      if (element.id == item.id) {
        print("=====> Updating Category");
        element.name = item.name;
        element.keywords = item.keywords;
        element.styles = item.styles;
      }
    });
    update();
  }

  void refreshGetCategoryList() async {
    // await global.checkBody().then((value) {
    //   if (value) {
    GetAllCategories res = await ApiHelper.getAllCategories(token);
    _items = [];
    // print(jsonEncode(res.data!.record!).toString());
    // _items = res.data!.record!.toList();
    for (int i = 0; i < res.data!.record!.toList().length; i++) {
      // Category item = Category.fromJson(jsonEncode(res.data!.record![i]));
      // print(res.data!.record![i].name.toString());
      // print(res.data!.record![i].keywords.toString());
      // print(res.data!.record![i].styles.toString());
      Category item = Category.fromJson(res.data!.record![i].toJson());
      print(item.name.toString());
      // print(item.keywords!.toString());
      // print(item.styles!.toString());
      print(item.styles![1].value.toString());
      _items.add(item);
    }
    update();

    // print(res.data!.record![1].name);
    //   }
    // });
    // ApiHelper.getAllCategories(token);
  }

  void notify() {
    showSnackBar("Tapped", "tapped on first", duration: Duration(seconds: 1));
  }

  // final List _onTap = [
  //   Get.to(AddEmployee()),
  //   Get.to(AddEmployee()),
  //   Get.to(AddEmployee()),
  //   Get.to(AddEmployee()),

  //   // showSnackBar("Tapped", "tapped on first", duration: Duration(seconds: 2)),
  //   // showSnackBar("Tapped", "tapped on second", duration: Duration(seconds: 2)),
  //   // showSnackBar("Tapped", "tapped on third", duration: Duration(seconds: 2)),
  //   // showSnackBar("Tapped", "tapped on fourth", duration: Duration(seconds: 2)),
  //   // "Employee Attendance",
  //   // "Employee Event",
  //   // "Payroll",
  // ].obs();

  // List<Color> get getColors => _colors;
  RxString get getOnClicked => _onClicked;
  List get getItem => _items;
  // List get getFilteredItem => _filteredItemList;
  List get getFilteredItem => _filteredItemList;
  // List get getFun => _onTap;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
