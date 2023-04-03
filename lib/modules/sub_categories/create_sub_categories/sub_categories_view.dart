import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_chip_tags/flutter_chip_tags.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../../apiHelper.dart';
import '../../../global.dart' as global;

import '../../../models/categoryModel.dart';
import '../../../models/subCategoryModel.dart';
import '../../../routes/app_pages.dart';
import '../../baseroute/BaseRoute.dart';
import '../../bottomNav/bottom_nav_controller.dart';
import '../../bottomNav/bottom_nav_screen.dart';
import '../../employees/total_employee.dart';
import '../../home/home_controller.dart';
import '../../login/login_controller.dart';
import '../../view_sub_categories/view_sub_categories_controller.dart';
import 'sub_categories_controller.dart';
// import 'sub_categories_controller.dart';

class SubCategoriesView extends BaseRoute {
  SubCategoriesView({Key? key});
  final SubCategoriesController subCatController =
      Get.put(SubCategoriesController());
  final LoginController loginController = Get.put(LoginController());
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
            'Create Sub Categories',
            style: TextStyle(color: Colors.white, fontSize: 23),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
            child: GetBuilder<SubCategoriesController>(builder: (controller) {
          return SingleChildScrollView(
            child: Form(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              key: controller.CheckDetailsFormKey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      "* All Fields required *",
                      style: TextStyle(color: Colors.red.shade700),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),

                      child: Container(
                        // width: 160,
                        width: Get.width,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade400,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: DropdownButton<String>(
                          isExpanded: true,
                          hint: Padding(
                            padding: EdgeInsets.only(
                              left: 12.0,
                            ),
                            child: Text("Select Category"),
                          ),
                          value: controller.getCat.toString(),
                          // value: (controller.getCat.toString().length > 5)
                          //     ? '${controller.getCat.toString().substring(0, 5)}...'
                          //     : controller.getCat.toString(),

                          // value: controller.getCat.toString().length > 10
                          //     ? controller.getCat.toString().substring(1, 9)
                          //     : controller.getCat.toString() + "...",

                          icon: SizedBox(
                            width: Get.width / 1.9,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Icon(Icons.expand_more),
                            ),
                          ),
                          elevation: 16,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                          ),
                          underline: Container(
                            height: 0,
                            color: Colors.transparent,
                          ),
                          onChanged: (newValue) {
                            // setState(() {
                            //   dropdownValue = newValue;
                            // });
                            controller.setCategory(newValue!);
                          },
                          items: controller.getCatItem
                              .map<DropdownMenuItem<String>>(
                            (String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Container(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(value),
                                  ),
                                ),
                              );
                            },
                          ).toList(),
                        ),
                        //     ),
                        //     Icon(Icons.arrow_drop_down),
                        //   ],
                        // ),
                      ),
                      // }),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 15.0, right: 15.0, left: 20.0, bottom: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Create Sub Categories",
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 15.0, right: 15.0, left: 15.0),
                    child: Material(
                      elevation: 3.5,
                      borderRadius: BorderRadius.circular(10),
                      child: TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please Enter Sub Category';
                          }
                          return null;
                        },
                        controller: controller.subCatController,
                        onChanged: (value) {
                          // employeeController.filterEmp(value);
                          // controller.filterItemList(value);
                        },
                        // autofocus: true,
                        style: TextStyle(
                            color: Colors.grey.shade900, fontSize: 20),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.withOpacity(.2),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey.shade100,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey.shade100),
                          ),
                          // prefixIcon: const Icon(Icons.search),
                          // suffixIcon: Icon(Icons.visibility_off),
                          hintText: 'Enter Sub Categories ',
                          hintStyle:
                              const TextStyle(color: Colors.grey, fontSize: 15),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: ChipTags(
                      list: controller.getKeywordsList,
                      createTagOnSubmit: true,
                      chipColor: Colors.black.withOpacity(0.1),
                      iconColor: Colors.black,
                      textColor: Colors.black,
                      chipPosition: ChipPosition.above,
                      decoration: InputDecoration(hintText: "Enter Keywords"),
                      keyboardType: TextInputType.text,
                    ),
                  ),
                  // SizedBox(
                  //   width: 10,
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.only(
                  //       right: 15.0, left: 20.0, bottom: 8),
                  //   child: Align(
                  //     alignment: Alignment.centerLeft,
                  //     child: Text(
                  //       "Add Keywords",
                  //       style: TextStyle(
                  //         color: Colors.grey.shade700,
                  //         fontWeight: FontWeight.w500,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.only(
                  //       bottom: 15.0, right: 15.0, left: 15.0),
                  //   child: Material(
                  //     elevation: 3.5,
                  //     borderRadius: BorderRadius.circular(10),
                  //     child: TextFormField(
                  //       validator: (value) {
                  //         if (value!.isEmpty) {
                  //           return 'Please Enter Keywords';
                  //         }
                  //         return null;
                  //       },
                  //       controller: controller.keywordController,
                  //       onChanged: (value) {
                  //         // employeeController.filterEmp(value);
                  //         // controller.filterItemList(value);
                  //       },
                  //       // autofocus: true,
                  //       style: TextStyle(
                  //           color: Colors.grey.shade900, fontSize: 20),
                  //       decoration: InputDecoration(
                  //         filled: true,
                  //         fillColor: Colors.grey.withOpacity(.2),
                  //         enabledBorder: OutlineInputBorder(
                  //           borderSide: BorderSide(
                  //             color: Colors.grey.shade100,
                  //           ),
                  //           borderRadius: BorderRadius.circular(10),
                  //         ),
                  //         border: OutlineInputBorder(
                  //           borderRadius: BorderRadius.circular(10),
                  //           borderSide: BorderSide(color: Colors.grey.shade100),
                  //         ),
                  //         // prefixIcon: const Icon(Icons.search),
                  //         // suffixIcon: Icon(Icons.visibility_off),
                  //         hintText: 'keywords: study education ',
                  //         hintStyle:
                  //             const TextStyle(color: Colors.grey, fontSize: 15),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 15.0, right: 15.0, left: 20.0, bottom: 8),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GetBuilder<SubCategoriesController>(
                            builder: (controller) {
                              return Container(
                                height: 15,
                                width: 15,
                                // color: Colors.amber,
                                color: controller.getCurrentColor,
                                // child: Text(""),
                              );
                            },
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          InkWell(
                            onTap: () {
                              // Get.find<BottomNavController>().changePage(BnbItem.home);
                              Get.defaultDialog(
                                title: "Pick an Color",
                                middleText: "to pick image",
                                // textCancel: "Camera",
                                // onCancel: () => pickImage(ImageSource.camera),
                                // textConfirm: "Gallery",
                                // onConfirm: () => pickImage(ImageSource.gallery),
                                content: ListView(
                                  shrinkWrap: true,
                                  children: [
                                    // SizedBox(
                                    //   height: 45,
                                    //   child: TextField(
                                    //     // controller: employeeController.empFinder,
                                    //     onChanged: (value) {
                                    //       // employeeController.filterEmp(value);
                                    //       // controller.filterItemList(value);
                                    //     },
                                    //     // autofocus: true,
                                    //     style: TextStyle(
                                    //         color: Colors.grey.shade900,
                                    //         fontSize: 20),
                                    //     decoration: InputDecoration(
                                    //       filled: true,
                                    //       fillColor:
                                    //           Colors.grey.withOpacity(.2),
                                    //       enabledBorder: OutlineInputBorder(
                                    //         borderSide: BorderSide(
                                    //           color: Colors.grey.shade100,
                                    //         ),
                                    //         borderRadius:
                                    //             BorderRadius.circular(10),
                                    //       ),
                                    //       border: OutlineInputBorder(
                                    //         borderRadius:
                                    //             BorderRadius.circular(10),
                                    //         borderSide: BorderSide(
                                    //             color: Colors.grey.shade100),
                                    //       ),
                                    //       // prefixIcon: const Icon(Icons.search),
                                    //       // suffixIcon: Icon(Icons.visibility_off),
                                    //       hintText: 'Text ',
                                    //       hintStyle: const TextStyle(
                                    //           color: Colors.grey, fontSize: 15),
                                    //     ),
                                    //   ),
                                    // ),
                                    // SizedBox(
                                    //   height: 2,
                                    // ),
                                    ColorPicker(
                                      pickerColor:
                                          subCatController.getPickerColor,
                                      onColorChanged:
                                          subCatController.changeColor,
                                    ),
                                  ],
                                ),
                                backgroundColor: Colors.white,
                                titleStyle: TextStyle(color: Colors.grey),
                                middleTextStyle: TextStyle(color: Colors.grey),
                                actions: [
                                  TextButton(
                                    onPressed: () => Get.back(),
                                    child: Text('Cancel'),
                                  ),
                                  ElevatedButton(
                                    // onPressed: () => Get.back(result: selectedColor),
                                    onPressed: () {
                                      subCatController.updateCurrentColor(
                                          subCatController.getPickerColor);
                                      Get.back();
                                      // global.showSnackBar(

                                      //   "You Picked",
                                      //   "${subCatController.getCurrentColor}",
                                      //   duration: Duration(seconds: 3),
                                      // );
                                      controller.setColor(subCatController
                                          .getCurrentColor
                                          .toString());

                                      // Get.snackbar(
                                      //     "You Picked",
                                      //     backgroundColor:
                                      //         subCatController.getCurrentColor,
                                      //     "This Color",
                                      //     dismissDirection:
                                      //         DismissDirection.horizontal,
                                      //     showProgressIndicator: false,
                                      //     isDismissible: true,
                                      //     duration: Duration(seconds: 2),
                                      //     snackPosition: SnackPosition.BOTTOM);
                                    },
                                    // },
                                    child: Text('OK'),
                                  ),
                                ],
                              );
                            },
                            child: Text(
                              "Choose Color",
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  InkWell(
                    onTap: () async {
                      controller.checkDetails();

                      // var rootId = (Get.find<HomeController>().getItem.where(
                      //     (element) =>
                      //         element!.name == controller.getCat.toString()));
                      String categoryRootId = "";
                      String categoryName = "";
                      var len = Get.find<HomeController>().getItem.length;
                      for (int i = 0; i < len; i++) {
                        if (controller.getCat.toString() ==
                            Get.find<HomeController>().getItem[i].name) {
                          categoryRootId = Get.find<HomeController>()
                              .getItem[i]
                              .id
                              .toString();

                          categoryName = Get.find<HomeController>()
                              .getItem[i]
                              .name
                              .toString();
                        }
                      }

                      // print(categoryRootId);

                      // print(rootId.id);
                      controller.setSubCategory(
                          controller.subCatController.text.toString().trim());
                      // List<String> keys = controller.createKeywordList();
                      // print(
                      //     "Sending Data ${controller.token} ${controller.getSubCat} ${controller.getCol} ${categoryRootId}");

                      // api call
                      controller.canSendData
                          ? await ApiHelper.createSubCategories(
                              controller.token,
                              controller.getSubCat,
                              controller.getCol,
                              categoryRootId,
                              controller.getKeywordsList,
                            )
                          : global.showSnackBar(
                              "Ops!", "Some Fields are missing",
                              duration: Duration(seconds: 1));
                      controller.subCatController.clear();
                      // controller.keywordController.clear();
                      controller.clearKeywords();

                      // Get.put(BottomNavController());
                      // Get.off(BottomNavScreen(pageIndex: 0));
                      print("Sending this items");
                      print("Token ${controller.token}");
                      print("Category root id ${categoryRootId}");
                      print("Category name ${categoryName}");

                      List<SubCategory> subCategoryList =
                          await ApiHelper.getSubCategories(
                        controller.token,
                        categoryRootId,
                      );
                      print(
                          "Printing Sub Categories Items ${subCategoryList.length} <==");
                      subCategoryList.forEach((element) {
                        print(element.name);
                        print(element.id);
                        print(element.styles.toString());
                      });
                      var foo = Get.put(ViewSubCategoriesController());
                      Get.find<ViewSubCategoriesController>()
                          .setCategoryHeading(categoryName);
                      Get.find<ViewSubCategoriesController>()
                          .updateList(subCategoryList);
                      Get.toNamed(Routes.VIEWSUBCATEGORIES);
                    },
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
                          "Submit",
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
        })),
      ),
    );
  }
}
