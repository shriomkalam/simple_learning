import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../global.dart' as global;
// import 'package:staffin/app/routes/app_pages.dart';

import '../../models/employee.dart';

class EmployeeController extends GetxController {
  bool isLoaded = false.obs();
  final TextEditingController empFinder = TextEditingController().obs();
  final getStorge = GetStorage();
  var name = "";
  @override
  void onInit() {
    super.onInit();
    name = getStorge.read("name");
    findEmployeeList = _employeeList;
    update();
  }

  final List<IconData> _icons = [
    Icons.person,
    Icons.person,
    Icons.celebration,
    Icons.book,
  ].obs();

  final List<String> _titles = [
    "Total Employee",
    "Employee Attendance",
    "Employee Event",
    "Payroll",
  ].obs();

  final List<Employee> _employeeList = [
    Employee(
      active: false,
      department: "Mobile App",
      designation: "Android",
      dob: "30/05/1995",
      eid: "TPIT00138",
      exp: "1 Year 5 month",
      ename: "Cameron Williamson",
      image: "assets/images/employee1.png",
    ),
    Employee(
      active: true,
      department: "Mobile App",
      designation: "Flutter",
      dob: "30/05/1995",
      eid: "TPIT00118",
      exp: "1 Year 5 month",
      ename: "Williamson Cameron",
      image: "assets/images/employee2.png",
    ),
    Employee(
      active: false,
      department: "Backend",
      designation: "PHP",
      dob: "30/05/1995",
      eid: "TPIT10148",
      exp: "1 Year 5 month",
      ename: "Anthony Dicosta",
      image: "assets/images/employee3.png",
    ),
    Employee(
      active: true,
      department: "Backend",
      designation: "Node JS",
      dob: "30/05/1995",
      eid: "TPIT00548",
      exp: "1 Year 5 month",
      ename: "Ajay Devgan",
      image: "assets/images/employee1.png",
    ),
    Employee(
      active: false,
      department: "Mobile App",
      designation: "Android",
      dob: "30/05/1995",
      eid: "TPIT00138",
      exp: "1 Year 5 month",
      ename: "Sumit Pichai",
      image: "assets/images/employee1.png",
    ),
    Employee(
      active: true,
      department: "Mobile App",
      designation: "Flutter",
      dob: "30/05/1995",
      eid: "TPIT00118",
      exp: "1 Year 5 month",
      ename: "Bill Gates",
      image: "assets/images/employee2.png",
    ),
    Employee(
      active: false,
      department: "Backend",
      designation: "PHP",
      dob: "30/05/1995",
      eid: "TPIT10148",
      exp: "1 Year 5 month",
      ename: "Mark Zukergberg",
      image: "assets/images/employee3.png",
    ),
    Employee(
      active: true,
      department: "Backend",
      designation: "Node JS",
      dob: "30/05/1995",
      eid: "TPIT00548",
      exp: "1 Year 5 month",
      ename: "Tim Cook",
      image: "assets/images/employee1.png",
    ),
  ].obs();

  List<Employee> findEmployeeList = <Employee>[].obs();

  void filterEmp(String empName) {
    List<Employee> res;
    if (empName.isEmpty) {
      res = _employeeList;
    } else {
      res = _employeeList
          .where(
            (element) => element.ename.toString().toLowerCase().contains(
                  empName.toString().toLowerCase(),
                ),
          )
          .toList();
    }
    findEmployeeList = res;
    update();

    // refresh();
  }

  void removeEmpById(String eId) {
    print(_employeeList.length);
    print(eId);
    findEmployeeList.removeWhere((element) => element.eid == eId);
    // _employeeList.removeWhere((element) => element.eid == eId);

    // for (int i = 0; i < _employeeList.length; i++) {
    //   print("${_employeeList[i].eid}, $eId");
    //   if (_employeeList[i].eid == eId) {
    //     print("FOUND SIMILAR ");
    //     _employeeList.remove(_employeeList[i]);
    //     update();
    //     refresh();
    //   }
    // }
    // print(_employeeList.length);
    // global.hideLoader();

    update();
  }

  List<IconData> get getIcons => _icons;
  List<String> get getTitles => _titles;
  List<Employee> get getEmpList => _employeeList;
  List<Employee> get getFilteredList => findEmployeeList;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
