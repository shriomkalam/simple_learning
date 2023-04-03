import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../global.dart' as global;

import '../baseroute/BaseRoute.dart';
import '../employees/total_employee.dart';
import '../login/login_controller.dart';
import 'quickAddController.dart';
// import 'schedule_controller.dart';

class QuickAddView extends BaseRoute {
  QuickAddView({Key? key});
  final QuickAddController quickController = Get.put(QuickAddController());
  // final LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // body: Center(child: Text("Schedule Page")),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: () {
                // loginController.logout();
                Get.back();
              },
              icon: Icon(Icons.arrow_back),
              color: Colors.white,
            )
          ],
          backgroundColor: Colors.red.shade800,
          elevation: 0,
          title: const Text(
            'Quick Add',
            style: TextStyle(color: Colors.white, fontSize: 23),
          ),
          centerTitle: true,
        ),
        body: GetBuilder<QuickAddController>(builder: (controller) {
          return

              // body:
              ListView.builder(
                  itemCount: controller.getItemList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          left: 8.0, right: 8.0, top: 5.0),
                      child: Container(
                        // height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.05),
                              Colors.black.withOpacity(0.085),
                              Colors.black.withOpacity(0.05),
                            ],
                          ),
                        ),
                        child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              "${controller.getItemList[index]["content"]}",
                              style: TextStyle(fontSize: 16),
                            )),
                      ),
                    );
                  });
        })

        // body: GetBuilder<QuickAddController>(
        //   builder: (controller) {
        //     return Column(
        //       children: [
        //         ListView.builder(
        //           itemCount: controller.getItemList.length,
        //           // itemCount: 1,
        //           itemBuilder: (context, index) {
        //             Text(
        //               "${controller.getItemList[index]["content"]}",
        //               style: TextStyle(color: Colors.black),
        //             );
        //             // Container();
        //           },
        //         ),
        //       ],
        //     );
        //     // return ListView(
        //     //   children: ,
        //     // )
        //   },
        // ),

        // body: GetBuilder<QuickAddController>(
        //   builder: (controller) {
        //     return ListView(
        //       // primary: true,
        //       children: [
        //         // Padding(
        //         //   padding: const EdgeInsets.all(15.0),
        //         //   child: Material(
        //         //     elevation: 3.5,
        //         //     borderRadius: BorderRadius.circular(10),
        //         //     child: TextField(
        //         //       // controller: employeeController.empFinder,
        //         //       onChanged: (value) {
        //         //         // employeeController.filterEmp(value);
        //         //       },
        //         //       // autofocus: true,
        //         //       style:
        //         //           TextStyle(color: Colors.grey.shade900, fontSize: 20),
        //         //       decoration: InputDecoration(
        //         //         filled: true,
        //         //         fillColor: Colors.grey.withOpacity(.2),
        //         //         enabledBorder: OutlineInputBorder(
        //         //           borderSide: BorderSide(
        //         //             color: Colors.grey.shade100,
        //         //           ),
        //         //           borderRadius: BorderRadius.circular(10),
        //         //         ),
        //         //         border: OutlineInputBorder(
        //         //           borderRadius: BorderRadius.circular(10),
        //         //           borderSide: BorderSide(color: Colors.grey.shade100),
        //         //         ),
        //         //         prefixIcon: const Icon(Icons.search),
        //         //         // suffixIcon: Icon(Icons.visibility_off),
        //         //         hintText: 'Search ',
        //         //         hintStyle:
        //         //             const TextStyle(color: Colors.grey, fontSize: 15),
        //         //       ),
        //         //     ),
        //         //   ),
        //         // ),

        //         // Flexible(
        //         //   child: ListView(
        //         //     shrinkWrap: true,
        //         //     primary: false,
        //         //     children: [
        //         ListView.builder(
        //           // itemCount: controller.getItemList.length,
        //           itemCount: 1,
        //           itemBuilder: (context, index) {
        //             // Text("${controller.getItemList[index]["content"]}");
        //             Container();
        //           },
        //         )
        //         //     ],
        //         //   ),
        //         // ),
        //       ],
        //     );
        //   },
        // ),
        );
  }
}
