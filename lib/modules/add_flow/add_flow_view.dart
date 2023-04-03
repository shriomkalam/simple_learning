import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../global.dart' as global;

import '../baseroute/BaseRoute.dart';
// import '../employees/total_employee.dart';
// import '../login/login_controller.dart';
import '../sub_categories/create_prompt/create_prompt_view.dart';
import 'add_flow_controller.dart';
import 'components/create_audio.dart';
import 'components/create_picture.dart';
import 'components/create_text.dart';
import 'components/create_video.dart';

class AddFlowView extends BaseRoute {
  AddFlowView({Key? key});
  final AddFlowController addFlowController = Get.put(AddFlowController());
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
          title: GetBuilder<AddFlowController>(
            builder: (controller) {
              return Text(
                controller.getSubCategory.name.toString(),
                style: TextStyle(color: Colors.white, fontSize: 23),
              );
            },
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              SizedBox(
                height: 10,
              ),
              // Video
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  decoration: BoxDecoration(
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.grey.withOpacity(0.1),
                    //     spreadRadius: 2,
                    //     blurRadius: 4,
                    //     offset: Offset(0, 3), // changes position of shadow
                    //   ),
                    // ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.videocam_outlined,
                              color: Colors.red.shade700,
                            ),
                            SizedBox(
                              width: 7,
                            ),
                            Text(
                              "Record Video",
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // print("tapped");
                                Get.to(() => CreateVideoView());
                              },
                              child: Icon(
                                Icons.add,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => CreatePromptView());
                              },
                              child: Icon(
                                Icons.terminal,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("12"),
                            SizedBox(
                              width: 13,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Audio
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  decoration: BoxDecoration(
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.grey.withOpacity(0.1),
                    //     spreadRadius: 2,
                    //     blurRadius: 4,
                    //     offset: Offset(0, 3), // changes position of shadow
                    //   ),
                    // ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.volume_down_alt,
                              color: Colors.red.shade700,
                            ),
                            SizedBox(
                              width: 7,
                            ),
                            Text(
                              "Record Audio",
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // print("tapped");
                                Get.to(() => CreateAudioView());
                              },
                              child: Icon(
                                Icons.add,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => CreatePromptView());
                              },
                              child: Icon(
                                Icons.terminal,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("12"),
                            SizedBox(
                              width: 13,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ), // Audio
              // Picture
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  decoration: BoxDecoration(
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.grey.withOpacity(0.1),
                    //     spreadRadius: 2,
                    //     blurRadius: 4,
                    //     offset: Offset(0, 3), // changes position of shadow
                    //   ),
                    // ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.red.shade700,
                            ),
                            SizedBox(
                              width: 7,
                            ),
                            Text(
                              "Take Picture",
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // print("tapped");
                                Get.to(() => CreatePictureView());
                              },
                              child: Icon(
                                Icons.add,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => CreatePromptView());
                              },
                              child: Icon(
                                Icons.terminal,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("12"),
                            SizedBox(
                              width: 13,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Text
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  decoration: BoxDecoration(
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.grey.withOpacity(0.1),
                    //     spreadRadius: 2,
                    //     blurRadius: 4,
                    //     offset: Offset(0, 3), // changes position of shadow
                    //   ),
                    // ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.text_fields_outlined,
                              color: Colors.red.shade700,
                            ),
                            SizedBox(
                              width: 7,
                            ),
                            Text(
                              "Enter Text",
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // print("tapped");
                                Get.to(() => CreateTextView());
                              },
                              child: Icon(
                                Icons.add,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => CreatePromptView());
                              },
                              child: Icon(
                                Icons.terminal,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("12"),
                            SizedBox(
                              width: 13,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
