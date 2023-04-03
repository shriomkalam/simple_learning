// import 'package:flutter/material.dart';

// import 'package:get/get.dart';
// // import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// // import 'package:staffin/app/modules/login/login_controller.dart';
// import '../../global.dart' as global;

// // import '../baseroute/BaseRoute.dart';
// // import '../employees/total_employee.dart';
// // import '../login/login_controller.dart';
// import '../baseroute/BaseRoute.dart';
// import 'view_sub_categories_controller.dart';

// class ViewSubCategoriesView extends BaseRoute {
//   ViewSubCategoriesView({Key? key});
//   final ViewSubCategoriesController viewSubCategoriesController =
//       Get.put(ViewSubCategoriesController());
//   // final LoginController loginController = Get.put(LoginController());
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Center(child: Text("Sub Categories View")),

import 'package:flutter/material.dart';
import 'package:flutter_chip_tags/flutter_chip_tags.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import 'package:get/get.dart';
import 'package:simple_learning/apiHelper.dart';
import 'package:simple_learning/modules/add_flow/add_flow_view.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../global.dart' as global;

import '../../models/subCategoryModel.dart';
import '../../models/viewSubCategoriesModel.dart';
import '../../routes/app_pages.dart';
import '../../utils/color_utils.dart';
import '../add_flow/add_flow_controller.dart';
import '../baseroute/BaseRoute.dart';
import '../employees/total_employee.dart';
import '../home/home_controller.dart';
import '../login/login_controller.dart';
import '../sub_categories/bottomNav/bottom_nav_binding.dart';
import '../sub_categories/bottomNav/bottom_nav_screen.dart';
import '../sub_categories/create_sub_categories/sub_categories_binding.dart';
import '../sub_categories/create_sub_categories/sub_categories_controller.dart';
import '../sub_categories/create_sub_categories/sub_categories_update_controller.dart';
import '../view_sub_categories/view_sub_categories_controller.dart';
// import 'home_controller.dart';

class ViewSubCategoriesView extends BaseRoute {
  ViewSubCategoriesView({Key? key});
  // final ViewSubCategoriesController viewSubCategoriesController =
  //     Get.put(ViewSubCategoriesController());
  final LoginController loginController = Get.put(LoginController());
  final SubCategoriesUpdateController subCategoriesUpdateController =
      Get.put(SubCategoriesUpdateController());
  final ViewSubCategoriesController viewSubCategoriesController =
      Get.put(ViewSubCategoriesController());

  @override
  Widget build(BuildContext context) {
    // return
    // Scaffold(
    //   body: Center(
    //     child: Text("Sub Categories"),
    //   ),
    // );
    // print("==> Header");
    // print("==> Is Below");
    // print(global.getApiHeaders(false).toString());
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.put(() => SubCategoriesBinding());
          Get.put(() => SubCategoriesBottomNavBinding());
          // Get.to(SubCategoriesView());
          Get.to(() => SubCategoriesBottomNavScreen(pageIndex: 0));
        },
        icon: const Icon(Icons.playlist_add),
        label: const Text('Add Sub Categories'),
        backgroundColor: Colors.red.shade800,
      ),
      appBar: AppBar(
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       Get.defaultDialog(
        //         title: "Sure Want to delete?",
        //         content: Text("this category"),
        //         actions: [
        //           TextButton(
        //             // onPressed: () => Get.back(),

        //             onPressed: () => Get.back(),
        //             child: Text('Cancel'),
        //           ),
        //           ElevatedButton(
        //             // onPressed: () => Get.back(result: selectedColor),
        //             onPressed: () {
        //               // dialogeController.updateCurrentColor(
        //               //     dialogeController.getPickerColor);
        //               Get.back();
        //               // global.showSnackBar(

        //               //   "You Picked",
        //               //   "${dialogeController.getCurrentColor}",
        //               //   duration: Duration(seconds: 3),
        //               // );

        //               // Get.snackbar(
        //               //     "You Picked",
        //               //     backgroundColor:
        //               //         dialogeController.getCurrentColor,
        //               //     "This Color",
        //               //     dismissDirection:
        //               //         DismissDirection.horizontal,
        //               //     showProgressIndicator: false,
        //               //     isDismissible: true,
        //               //     duration: Duration(seconds: 2),
        //               //     snackPosition: SnackPosition.BOTTOM);
        //             },
        //             // },
        //             child: Text('OK'),
        //           ),
        //         ],
        //       );
        //       // ApiHelper.logout();
        //     },
        //     icon: Icon(Icons.delete),
        //     color: Colors.white,
        //   ),
        //   IconButton(
        //     onPressed: () {
        //       Get.defaultDialog(
        //         title: "Sure Want to Edit?",
        //         content: Text("this category"),
        //         actions: [
        //           TextButton(
        //             // onPressed: () => Get.back(),

        //             onPressed: () => Get.back(),
        //             child: Text('Cancel'),
        //           ),
        //           ElevatedButton(
        //             // onPressed: () => Get.back(result: selectedColor),
        //             onPressed: () {
        //               // dialogeController.updateCurrentColor(
        //               //     dialogeController.getPickerColor);
        //               Get.back();
        //               // global.showSnackBar(

        //               //   "You Picked",
        //               //   "${dialogeController.getCurrentColor}",
        //               //   duration: Duration(seconds: 3),
        //               // );

        //               // Get.snackbar(
        //               //     "You Picked",
        //               //     backgroundColor:
        //               //         dialogeController.getCurrentColor,
        //               //     "This Color",
        //               //     dismissDirection:
        //               //         DismissDirection.horizontal,
        //               //     showProgressIndicator: false,
        //               //     isDismissible: true,
        //               //     duration: Duration(seconds: 2),
        //               //     snackPosition: SnackPosition.BOTTOM);
        //             },
        //             // },
        //             child: Text('OK'),
        //           ),
        //         ],
        //       );
        //       // ApiHelper.logout();
        //     },
        //     icon: Icon(Icons.edit),
        //     color: Colors.white,
        //   )
        // ],
        backgroundColor: Colors.red.shade800,
        elevation: 0,
        title:
            // const Text(
            //   'Sub Categories',
            //   style: TextStyle(color: Colors.white, fontSize: 23),
            // ),
            GetBuilder<ViewSubCategoriesController>(
          builder: (controller) {
            return Text(
              controller.getCategoryHeading,
              style: TextStyle(color: Colors.white, fontSize: 23),
            );
          },
        ),
        centerTitle: true,
      ),
      body: GetBuilder<ViewSubCategoriesController>(
        builder: (controller) {
          return ListView(
            physics: BouncingScrollPhysics(),
            // primary: true,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: SizedBox(
                  height: 50,
                  child: Material(
                    elevation: 3.5,
                    borderRadius: BorderRadius.circular(10),
                    child: TextField(
                      // controller: employeeController.empFinder,
                      onChanged: (value) {
                        controller.filterList(value);
                        // controller.filterItemList(value);
                      },
                      // autofocus: true,
                      style:
                          TextStyle(color: Colors.grey.shade900, fontSize: 20),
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
                        prefixIcon: const Icon(Icons.search),
                        // suffixIcon: Icon(Icons.visibility_off),
                        hintText: 'Search ',
                        hintStyle:
                            const TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true, // new line
                    itemCount: viewSubCategoriesController
                        .subCategoryFilteredList.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onLongPress: () async {
                          bool apiResp = false;
                          viewSubCategoriesController.highlightTrue();

                          viewSubCategoriesController.highlightThis(
                              viewSubCategoriesController
                                  .subCategoryFilteredList[index].id
                                  .toString());

                          await Get.defaultDialog(
                            title:
                                "${viewSubCategoriesController.subCategoryFilteredList[index].name.toString()}",
                            content: Text("Do you want to delete or edit?"),
                            actions: [
                              TextButton(
                                onPressed: () async {
                                  // Get.find<BottomNavController>().changePage(BnbItem.home);

                                  // setting cat name
                                  subCategoriesUpdateController
                                          .subCatController.text =
                                      viewSubCategoriesController
                                          .subCategoryFilteredList[index].name
                                          .toString();

                                  // setting key list
                                  subCategoriesUpdateController.setKeywordList(
                                      viewSubCategoriesController
                                          .subCategoryFilteredList[index]
                                          .keywords!);

                                  await Get.defaultDialog(
                                    barrierDismissible: false,
                                    title: "Update Categories",
                                    // middleText: "to pick image",
                                    // textCancel: "Camera",
                                    // onCancel: () => pickImage(ImageSource.camera),
                                    // textConfirm: "Gallery",
                                    // onConfirm: () => pickImage(ImageSource.gallery),
                                    content: GetBuilder<
                                            SubCategoriesUpdateController>(
                                        builder:
                                            (subCategoriesUpdateController) {
                                      // setting cat name

                                      // controller.catController
                                      //         .text =
                                      //     homeController
                                      //         .getItem[index]
                                      //         .name;

                                      // // setting key list
                                      // controller.setKeywordList(
                                      //     homeController
                                      //         .getItem[index]
                                      //         .keywords);

                                      // controller.changeColor(
                                      //     ColorUtils.fromString(
                                      //         homeController
                                      //             .getItem[index]
                                      //             .styles[1]
                                      //             .value
                                      //             .toString()));

                                      // // setting colors
                                      // controller.changeUpdateColor(
                                      //     ColorUtils.fromString(
                                      //         homeController
                                      //             .getItem[index]
                                      //             .styles[1]
                                      //             .value
                                      //             .toString()));

                                      // controller.
                                      //       .getItem[
                                      //           index]
                                      //       .styles[1]
                                      //       .value

                                      return WillPopScope(
                                        onWillPop: () async => false,
                                        child: Expanded(
                                          child: Form(
                                            autovalidateMode: AutovalidateMode
                                                .onUserInteraction,
                                            key: subCategoriesUpdateController
                                                .CheckDetailsFormKey,
                                            child: ListView(
                                              shrinkWrap: true,
                                              children: [
                                                SizedBox(
                                                  height: 70,
                                                  child: TextFormField(
                                                    controller:
                                                        subCategoriesUpdateController
                                                            .subCatController,
                                                    validator: (value) {
                                                      if (value!.isEmpty) {
                                                        return 'Please Enter Category';
                                                      }
                                                      return null;
                                                    },
                                                    onChanged: (value) {
                                                      // employeeController.filterEmp(value);
                                                      // controller.filterItemList(value);
                                                    },
                                                    // autofocus: true,
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontSize: 20),
                                                    decoration: InputDecoration(
                                                      filled: true,
                                                      fillColor: Colors.grey
                                                          .withOpacity(.2),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade100,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      border:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        borderSide: BorderSide(
                                                            color: Colors
                                                                .grey.shade100),
                                                      ),
                                                      // prefixIcon: const Icon(Icons.search),
                                                      // suffixIcon: Icon(Icons.visibility_off),
                                                      hintText: 'Text ',
                                                      hintStyle:
                                                          const TextStyle(
                                                              color:
                                                                  Colors.grey,
                                                              fontSize: 15),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                ChipTags(
                                                  list:
                                                      subCategoriesUpdateController
                                                          .getKeywordsList,
                                                  createTagOnSubmit: true,
                                                  chipColor: Colors.black
                                                      .withOpacity(0.1),
                                                  iconColor: Colors.black,
                                                  textColor: Colors.black,
                                                  chipPosition:
                                                      ChipPosition.above,
                                                  decoration: InputDecoration(
                                                      hintText:
                                                          "Enter Keywords"),
                                                  keyboardType:
                                                      TextInputType.text,
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      // Container(
                                                      //   height: 15,
                                                      //   width: 15,
                                                      //   // color: Colors.amber,
                                                      //   color: dialogeController.getCurrentColor,
                                                      //   // child: Text(""),
                                                      // ),
                                                      GetBuilder<
                                                          SubCategoriesUpdateController>(
                                                        builder: (controller) {
                                                          return Container(
                                                            height: 15,
                                                            width: 15,
                                                            // color: Colors.amber,
                                                            color: subCategoriesUpdateController
                                                                .getCurrentColor,
                                                            // child: Text(""),
                                                          );
                                                        },
                                                      ),
                                                      SizedBox(
                                                        width: 10,
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          Get.defaultDialog(
                                                            title:
                                                                'Pick a color!',
                                                            content:
                                                                SingleChildScrollView(
                                                              child:
                                                                  ColorPicker(
                                                                pickerColor:
                                                                    subCategoriesUpdateController
                                                                        .getPickerColor,
                                                                onColorChanged:
                                                                    subCategoriesUpdateController
                                                                        .changeColor,
                                                              ),
                                                            ),
                                                            actions: [
                                                              TextButton(
                                                                // onPressed: () => Get.back(),

                                                                onPressed: () {
                                                                  Get.back();
                                                                },
                                                                child: Text(
                                                                    'Cancel'),
                                                              ),
                                                              ElevatedButton(
                                                                // onPressed: () => Get.back(result: selectedColor),
                                                                onPressed: () {
                                                                  // controller.updateCurrentColor(controller.getUpdateColor);

                                                                  subCategoriesUpdateController
                                                                      .updateCurrentColor(
                                                                          subCategoriesUpdateController
                                                                              .getPickerColor);
                                                                  // print("=====>>>>>> Picked Color : ${controller.getUpdateColor}");
                                                                  Get.back();
                                                                },
                                                                // },
                                                                child:
                                                                    Text('OK'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                        child: Text(
                                                          "Choose Color",
                                                          style: TextStyle(
                                                            color: Colors
                                                                .grey.shade700,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    }),

                                    backgroundColor: Colors.white,
                                    titleStyle: TextStyle(color: Colors.grey),
                                    middleTextStyle:
                                        TextStyle(color: Colors.grey),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          // dialogeController
                                          //     .catController
                                          //     .clear();
                                          // dialogeController.keywordController.clear();
                                          Get.back();
                                          // dialogeController.createKeywordList();
                                          // dialogeController
                                          //     .clearKeywords();

                                          // // setting cat name
                                          // updateCategoriesController
                                          //         .catController
                                          //         .text =
                                          //     homeController
                                          //         .getItem[index]
                                          //         .name;

                                          // // setting key list
                                          // updateCategoriesController
                                          //     .setKeywordList(
                                          //         homeController
                                          //             .getItem[
                                          //                 index]
                                          //             .keywords);

                                          // print(
                                          //     "ELements of list: ${dialogeController.getKeywordsList.length}");
                                          // dialogeController.getKeywordsList.forEach((element) {
                                          //   print(element);
                                          // });
                                        },
                                        child: Text('Cancel'),
                                      ),
                                      ElevatedButton(
                                        // onPressed: () => Get.back(result: selectedColor),
                                        onPressed: () async {
                                          String categoryRootId = "";
                                          String categoryName = "";
                                          var len = Get.find<HomeController>()
                                              .getItem
                                              .length;
                                          for (int i = 0; i < len; i++) {
                                            if (subCategoriesUpdateController
                                                    .getCat
                                                    .toString() ==
                                                Get.find<HomeController>()
                                                    .getItem[i]
                                                    .name) {
                                              categoryRootId =
                                                  Get.find<HomeController>()
                                                      .getItem[i]
                                                      .id
                                                      .toString();

                                              categoryName =
                                                  Get.find<HomeController>()
                                                      .getItem[i]
                                                      .name
                                                      .toString();
                                            }
                                          }
                                          String categoryId =
                                              viewSubCategoriesController
                                                  .subCategoryFilteredList[
                                                      index]
                                                  .id
                                                  .toString();
                                          subCategoriesUpdateController
                                              .updateCurrentColor(
                                                  subCategoriesUpdateController
                                                      .getPickerColor);

                                          subCategoriesUpdateController
                                              .checkDetails();

                                          subCategoriesUpdateController
                                              .setCategory(
                                                  subCategoriesUpdateController
                                                      .subCatController.text
                                                      .toString()
                                                      .trim());
                                          // subCategoriesUpdateController.createKeywordList();
                                          // print(
                                          //     "CAt root id: ====> ${categoryId.toString()}");
                                          // return;

                                          try {
                                            subCategoriesUpdateController
                                                .checkDetails();
                                            if (subCategoriesUpdateController
                                                .canSendData) {
                                              apiResp = await ApiHelper
                                                  .updateCategories(
                                                      subCategoriesUpdateController
                                                          .token,
                                                      subCategoriesUpdateController
                                                          .getCat,
                                                      subCategoriesUpdateController
                                                          .getPickerColor
                                                          .toString(),
                                                      // categoryRootId,
                                                      subCategoriesUpdateController
                                                          .getKeywordsList,
                                                      categoryId);
                                              // .then((value) {
                                              // print("Value : $value");
                                              if (apiResp) {
                                                Get.back();
                                                // Get.back();
                                              }
                                              // }
                                              // );
                                            } else {
                                              global.showSnackBar("Ops!",
                                                  "Some Fields are missing",
                                                  duration:
                                                      Duration(seconds: 1));
                                            }
                                          } catch (e) {
                                            // update category local
                                            // SubCategory subCategory =
                                            //     SubCategory();
                                            // subCategory.name =
                                            //     viewSubCategoriesController
                                            //         .subCategoryFilteredList[
                                            //             index]
                                            //         .name
                                            //         .toString();
                                            // subCategory.keywords =
                                            //     viewSubCategoriesController
                                            //             .subCategoryFilteredList[
                                            //                 index]
                                            //             .keywords ??
                                            //         [];
                                            // subCategory.styles![1].value =
                                            //     viewSubCategoriesController
                                            //         .subCategoryFilteredList[
                                            //             index]
                                            //         .styles![1]
                                            //         .value;
                                            // viewSubCategoriesController
                                            //     .updateItem(subCategory);
                                            Get.back();
                                            // print(e);
                                          } finally {
                                            // Get.back();
                                            subCategoriesUpdateController
                                                .subCatController
                                                .clear();
                                            // subCategoriesUpdateController.keywordController.clear();
                                            subCategoriesUpdateController
                                                .clearKeywords();
                                          }

                                          // Get.back();
                                          // global.showSnackBar(

                                          //   "You Picked",
                                          //   "${createaCategoriesController.getCurrentColor}",
                                          //   duration: Duration(seconds: 3),
                                          // );
                                          // Get.back();

                                          // Get.snackbar(
                                          //     "You Picked",
                                          //     backgroundColor: createaCategoriesController.getCurrentColor,
                                          //     "This Color",
                                          //     dismissDirection: DismissDirection.horizontal,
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
                                  Get.back();
                                },
                                child: Text('Edit'),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red.shade700,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                onPressed: () async {
                                  // ApiHelper.deleteCategories();
                                  print("INside delete");
                                  try {
                                    String categoryId =
                                        viewSubCategoriesController
                                            .subCategoryFilteredList[index].id
                                            .toString();

                                    // if (createaCategoriesController
                                    //     .canSendData) {
                                    apiResp = await ApiHelper.deleteCategories(
                                        viewSubCategoriesController.token
                                            .toString(),
                                        viewSubCategoriesController
                                            .subCategoryFilteredList[index].name
                                            .toString(),
                                        viewSubCategoriesController
                                            .subCategoryFilteredList[index]
                                            .styles![1]
                                            .value
                                            .toString(),
                                        viewSubCategoriesController
                                                .subCategoryFilteredList[index]
                                                .keywords ??
                                            [],
                                        categoryId);
                                    // .then((value) {
                                    // print("Value : $value");
                                    if (apiResp) {
                                      viewSubCategoriesController
                                          .removeItem(categoryId);
                                      Get.back();
                                    }
                                    // }
                                    // );
                                    // } else {
                                    //   global.showSnackBar("Ops!",
                                    //       "Something went wrong",
                                    //       duration: Duration(
                                    //           seconds: 1));
                                    // }
                                  } catch (e) {
                                    Get.back();
                                    print(e);
                                  } finally {
                                    // Get.back();
                                    // viewSubCategoriesController.catController
                                    //     .clear();
                                    // // createaCategoriesController.keywordController.clear();
                                    // createaCategoriesController.clearKeywords();
                                  }
                                  // Get.back();
                                },
                                // },
                                child: Text('Delete'),
                              ),
                            ],
                          );
                          // ApiHelper.logout();

                          viewSubCategoriesController.highlightFalse();

                          viewSubCategoriesController.highlightNone();
                          // Get.back();

                          if (apiResp) {
                            global.showSnackBar(
                                "Success!", "Sub Category Updated",
                                duration: Duration(seconds: 1));
                          } else {
                            global.showSnackBar("Failed!", "Failed to update!",
                                duration: Duration(seconds: 1));
                          }

                          List<SubCategory> subCategoryList =
                              await ApiHelper.getSubCategories(controller.token,
                                  viewSubCategoriesController.getCategoryId);

                          subCategoryList.forEach((element) {
                            print(element.name);
                            print(element.id);
                            print(element.styles.toString());
                          });
                          // var foo = Get.put(ViewSubCategoriesController());
                          // Get.find<ViewSubCategoriesController>()
                          //     .setCategoryHeading(homeController
                          //         .getItem[index].name
                          //         .toString());
                          viewSubCategoriesController
                              .updateList(subCategoryList);
                        },
                        onTap: () async {
                          String? subCatId = viewSubCategoriesController
                              .subCategoryFilteredList[index].id
                              .toString();

                          String? token = viewSubCategoriesController.token;
                          SubCategory subCat = viewSubCategoriesController
                              .subCategoryFilteredList[index];

                          var foo = Get.put(AddFlowController());
                          Get.find<AddFlowController>().currentCategory(subCat);
                          // Get.find<ViewSubCategoriesController>()
                          //     .updateList(subCategoryList);
                          print("===> Sending to another page");
                          // Get.toNamed(Routes.VIEWSUBCATEGORIES);
                          Get.to(() => AddFlowView());
                        },
                        child: Padding(
                          padding:
                              const EdgeInsets.only(right: 10.0, left: 10.0),
                          child: Stack(
                            children: [
                              if (viewSubCategoriesController
                                      .getIsHighLighted &&
                                  viewSubCategoriesController
                                          .subCategoryFilteredList[index].id ==
                                      viewSubCategoriesController
                                          .getHighlightedItem)
                                Positioned(
                                  top: 0,
                                  right: 6,
                                  child: Center(
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.blue,
                                      size: 30,
                                    ),
                                  ),
                                ),
                              Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(8.0),
                                  ),
                                  // color: Colors.[100],
                                  border: Border.all(
                                    // color: Colors.blue,
                                    color: ColorUtils.fromString(
                                        viewSubCategoriesController
                                            .subCategoryFilteredList[index]
                                            .styles![1]
                                            .value
                                            .toString()),
                                    width: 3,
                                  ),
                                ),
                                padding: const EdgeInsets.all(15),
                                child: Center(
                                  child: Text(viewSubCategoriesController
                                      .subCategoryFilteredList[index].name
                                      .toString()),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    primary: false,
                    padding: const EdgeInsets.all(5),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
