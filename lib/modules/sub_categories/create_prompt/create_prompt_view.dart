import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../../global.dart' as global;

import '../../baseroute/BaseRoute.dart';
import '../../employees/total_employee.dart';
import '../../login/login_controller.dart';
import 'create_prompt_controller.dart';

class CreatePromptView extends BaseRoute {
  CreatePromptView({Key? key});
  final CreatePromptController createPromptController =
      Get.put(CreatePromptController());
  // final LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
            title: Text(
              'Create Prompt',
              style: TextStyle(color: Colors.white, fontSize: 23),
            ),
            centerTitle: true,
          ),
          body:
              //   GetBuilder<AddFlowController>(builder: (controller) {
              // return
              SingleChildScrollView(
            child: Form(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              // key: controller.CheckDetailsFormKey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 15.0, right: 15.0, left: 20.0, bottom: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Create Prompt",
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 70,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          bottom: 15.0, right: 15.0, left: 15.0),
                      child: Material(
                        elevation: 3.5,
                        borderRadius: BorderRadius.circular(10),
                        child: TextFormField(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please Enter Prompt Text';
                            }
                            return null;
                          },
                          // controller: controller.subCatController,
                          onChanged: (value) {
                            // employeeController.filterEmp(value);
                            // controller.filterItemList(value);
                          },
                          // autofocus: true,
                          style: TextStyle(
                              color: Colors.grey.shade900, fontSize: 20),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey.shade300.withOpacity(.2),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.grey.shade100,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade100),
                            ),
                            // prefixIcon: const Icon(Icons.search),
                            // suffixIcon: Icon(Icons.visibility_off),
                            hintText: 'Create Prompt',
                            hintStyle: const TextStyle(
                                color: Colors.grey, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // // Video Icon
                  // Padding(
                  //   padding: const EdgeInsets.only(
                  //     bottom: 12.0,
                  //     right: 20,
                  //     left: 20,
                  //   ),
                  //   child: Container(
                  //     height: 120,
                  //     decoration: BoxDecoration(
                  //       // boxShadow: [
                  //       //   BoxShadow(
                  //       //     color: Colors.grey.withOpacity(0.1),
                  //       //     spreadRadius: 2,
                  //       //     blurRadius: 4,
                  //       //     offset: Offset(0, 3), // changes position of shadow
                  //       //   ),
                  //       // ],
                  //       color: Colors.grey.shade300,
                  //       borderRadius: BorderRadius.circular(5),
                  //       boxShadow: [
                  //         BoxShadow(
                  //           color: Colors.grey.withOpacity(0.2),
                  //           spreadRadius: 1,
                  //           blurRadius: 5,
                  //           offset: Offset(0, 3),
                  //         ),
                  //       ],
                  //     ),
                  //     child: Padding(
                  //         padding: const EdgeInsets.all(8.0),
                  //         child: Center(
                  //           child: Icon(
                  //             Icons.videocam_outlined,
                  //             size: 60,
                  //             color: Colors.red.shade700,
                  //           ),
                  //         )),
                  //   ),
                  // ),

                  SizedBox(
                    height: 20,
                  ),
                  InkWell(
                    onTap: () async {},
                    child: Container(
                      height: 40,
                      width: Get.width / 1.6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10.0),
                          bottomRight: Radius.circular(10.0),
                          topLeft: Radius.circular(10.0),
                          bottomLeft: Radius.circular(10.0),
                        ),
                        color: Colors.red.shade800,
                        // border: Border.all(
                        //   // color: Colors.red,
                        //   width: 2,
                        // ),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "Create",
                          style: TextStyle(
                              // fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 19),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          //   ;

          // })
          ),
    );
  }
}
