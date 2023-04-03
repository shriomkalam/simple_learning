import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:staffin/app/global.dart';
// import 'package:staffin/app/routes/app_pages.dart';

import '../../../global.dart';
import '../../employees/add_employee/add_employee_page1.dart';

class CreatePromptController extends GetxController {
  final getStorge = GetStorage();
  // var name = "";
  @override
  void onInit() {
    super.onInit();
    // name = getStorge.read("name");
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

  // final List<String> _titles = [
  //   "Sales",
  //   "Books",
  //   "Technology",
  //   "Class 12",
  //   "Category 1",
  //   "Category 2",
  // ].obs();

  // void notify() {
  //   showSnackBar("Tapped", "tapped on first", duration: Duration(seconds: 1));
  // }

  // // final List _onTap = [
  // //   Get.to(AddEmployee()),
  // //   Get.to(AddEmployee()),
  // //   Get.to(AddEmployee()),
  // //   Get.to(AddEmployee()),

  // //   // showSnackBar("Tapped", "tapped on first", duration: Duration(seconds: 2)),
  // //   // showSnackBar("Tapped", "tapped on second", duration: Duration(seconds: 2)),
  // //   // showSnackBar("Tapped", "tapped on third", duration: Duration(seconds: 2)),
  // //   // showSnackBar("Tapped", "tapped on fourth", duration: Duration(seconds: 2)),
  // //   // "Employee Attendance",
  // //   // "Employee Event",
  // //   // "Payroll",
  // // ].obs();

  // List<Color> get getColors => _colors;
  // List<String> get getTitles => _titles;
  // // List get getFun => _onTap;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
