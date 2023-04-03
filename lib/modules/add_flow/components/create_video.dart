import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:video_player/video_player.dart';
import '../../../global.dart' as global;

import '../../baseroute/BaseRoute.dart';
import '../add_flow_controller.dart';

class CreateVideoView extends BaseRoute {
  Future<void> pickVideo() async {
    AddFlowController addFlowController = Get.put(AddFlowController());
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4', 'mkv', 'mov', 'avi'],
    );
    if (result != null) {
      PlatformFile file = result.files.first;

      // print(file.name);
      // print(file.bytes);
      // // print(file.size);
      // print("Size in MB: ${file.size / 1000000}");
      // print(file.extension);
      // print(file.path);
      addFlowController.playVideo(file.path.toString(), file.name, file.size);
      global.showSnackBar("Video Details",
          "Name : ${file.name} \nSize : ${file.size / 1000000} MB",
          duration: Duration(seconds: 1));
    } else {
      // User canceled the picker
      print("Nothing picked");
    }
  }

  CreateVideoView({Key? key});
  final AddFlowController addFlowController = Get.put(AddFlowController());
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // addFlowController.getVideoController.pause();
        return true;
      },
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                onPressed: () {
                  // loginController.logout();
                  Get.back();
                  // addFlowController.getVideoController.pause();
                },
                icon: Icon(Icons.arrow_back),
                color: Colors.white,
              )
            ],
            backgroundColor: Colors.red.shade800,
            elevation: 0,
            // title: GetBuilder<AddFlowController>(
            //   builder: (controller) {
            //     return Text(
            //       controller.getSubCategory.name.toString(),
            //       style: TextStyle(color: Colors.white, fontSize: 23),
            //     );
            //   },
            // ),
            title: Text("Create Record Video"),
            centerTitle: true,
          ),
          body: SafeArea(
            child: GetBuilder<AddFlowController>(
              builder: (controller) {
                return SingleChildScrollView(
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
                              "Create Video",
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
                                    return 'Please Enter Description';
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
                                  fillColor:
                                      Colors.grey.shade300.withOpacity(.2),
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
                                  hintText: 'Enter Description',
                                  hintStyle: const TextStyle(
                                      color: Colors.grey, fontSize: 15),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Video Icon
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: 12.0,
                            right: 20,
                            left: 20,
                          ),
                          child: InkWell(
                            onTap: () async {
                              await pickVideo();
                            },
                            child: Container(
                              height: 120,
                              decoration: BoxDecoration(
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: Colors.grey.withOpacity(0.1),
                                //     spreadRadius: 2,
                                //     blurRadius: 4,
                                //     offset: Offset(0, 3), // changes position of shadow
                                //   ),
                                // ],
                                color: Colors.grey.shade300,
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
                                  child: Center(
                                    child: Icon(
                                      Icons.videocam_outlined,
                                      size: 60,
                                      color: Colors.red.shade700,
                                    ),
                                  )),
                            ),
                          ),
                        ),

                        GetBuilder<AddFlowController>(
                          builder: (controller) {
                            return controller.getVideoPath != ""
                                // ? controller
                                //         .getVideoController.value.isInitialized
                                    ? Column(
                                        children: [
                                          Container(
                                              padding: const EdgeInsets.all(20),
                                              child: GestureDetector(
                                                onTap: () {
                                                  // controller.getVideoController
                                                  //         .value.isPlaying
                                                  //     ? controller
                                                  //         .getVideoController
                                                  //         .pause()
                                                  //     : controller
                                                  //         .getVideoController
                                                  //         .play();
                                                },
                                                // child: AspectRatio(
                                                //   aspectRatio: controller
                                                //       .getVideoController
                                                //       .value
                                                //       .aspectRatio,
                                                //   child: Stack(
                                                //     alignment:
                                                //         Alignment.bottomCenter,
                                                //     children: <Widget>[
                                                //       VideoPlayer(controller
                                                //           .getVideoController),
                                                //       // _ControlsOverlay(controller: controller.getVideoController),
                                                //       VideoProgressIndicator(
                                                //           controller
                                                //               .getVideoController,
                                                //           allowScrubbing: true),
                                                //     ],
                                                //   ),
                                                // ),
                                              
                                              )),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 30.0, right: 30.0),
                                            child: Column(
                                              children: [
                                                Text(controller.getVideoName),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                        "Size : ${controller.getVideoSize / 1000000} MB"),
                                                    InkWell(
                                                      onTap: () {
                                                        // controller
                                                        //     .getVideoController
                                                        //     .setVolume(controller
                                                        //                 .getVideoController
                                                        //                 .value
                                                        //                 .volume ==
                                                        //             0
                                                        //         ? 5
                                                        //         : 0);
                                                      },
                                                      // child: Container(
                                                      //   child: controller
                                                      //               .getVideoController
                                                      //               .value
                                                      //               .volume ==
                                                      //           0
                                                      //       ? Icon(
                                                      //           Icons
                                                      //               .volume_off,
                                                      //           size: 40,
                                                      //           color: Colors
                                                      //               .red
                                                      //               .shade700,
                                                      //         )
                                                      //       : Icon(
                                                      //           Icons
                                                      //               .volume_down,
                                                      //           size: 40,
                                                      //           color: Colors
                                                      //               .red
                                                      //               .shade700,
                                                      //         ),
                                                      // ),
                                                    
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      )
                                    // : Container()
                                : Container();
                          },
                        ),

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
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
