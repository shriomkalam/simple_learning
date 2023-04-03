import 'package:flutter/material.dart';
import 'package:flutter_chip_tags/flutter_chip_tags.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import 'package:get/get.dart';
import 'package:simple_learning/apiHelper.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../global.dart' as global;

import '../../models/categoryModel.dart';
import '../../models/categoryModel.dart' as style;
import '../../models/styleModel.dart';
import '../../models/createCategoriesDialogueController.dart';
import '../../models/updateCategoriesDialogueController.dart';
import '../../utils/color_utils.dart';
import '../quickadd/quickAddController.dart';
import '../../models/subCategoryModel.dart';
import '../../models/viewSubCategoriesModel.dart';
import '../../routes/app_pages.dart';
import '../baseroute/BaseRoute.dart';
import '../employees/total_employee.dart';
import '../login/login_controller.dart';
import '../quickadd/quickAddView.dart';
import '../view_sub_categories/view_sub_categories_binding.dart';
import '../view_sub_categories/view_sub_categories_controller.dart';
import '../view_sub_categories/view_sub_categories_view.dart';
import 'home_controller.dart';

class HomeView extends BaseRoute {
  HomeView({Key? key});
  final HomeController homeController = Get.put(HomeController());
  final LoginController loginController = Get.put(LoginController());
  final CreateaCategoriesController createaCategoriesController =
      Get.put(CreateaCategoriesController());
  final UpdateCategoriesController updateCategoriesController =
      Get.put(UpdateCategoriesController());
  final ViewSubCategoriesBinding subCatViewController =
      Get.put(ViewSubCategoriesBinding());
  // var dialogeController = Get.put(CreateaCategoriesController());
  final QuickAddController quickAddController = Get.put(QuickAddController());

  @override
  Widget build(BuildContext context) {
    // print("==> Header");
    // print("==> Is Below");
    // print(global.getApiHeaders(false).toString());
    return Scaffold(
      // resizeToAvoidBottomPadding: false,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              ApiHelper.logout();
            },
            icon: Icon(Icons.logout),
            color: Colors.white,
          )
        ],
        backgroundColor: Colors.red.shade800,
        elevation: 0,
        title: const Text(
          'Self Learning App',
          style: TextStyle(color: Colors.white, fontSize: 23),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          Get.width < 450
              ? await Get.defaultDialog(
                  title: "Create Categories",
                  content: GetBuilder<CreateaCategoriesController>(
                      builder: (controller) {
                    return Expanded(
                      child: Form(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        key: controller.CheckDetailsFormKey,
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            SizedBox(
                              height: 70,
                              child: TextFormField(
                                controller: controller.catController,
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
                                    borderSide:
                                        BorderSide(color: Colors.grey.shade100),
                                  ),
                                  // prefixIcon: const Icon(Icons.search),
                                  // suffixIcon: Icon(Icons.visibility_off),
                                  hintText: 'Text ',
                                  hintStyle: const TextStyle(
                                      color: Colors.grey, fontSize: 15),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),

                            ChipTags(
                              list: controller.getKeywordsList,
                              createTagOnSubmit: true,
                              chipColor: Colors.black.withOpacity(0.1),
                              iconColor: Colors.black,
                              textColor: Colors.black,
                              chipPosition: ChipPosition.above,
                              decoration:
                                  InputDecoration(hintText: "Enter Keywords"),
                              keyboardType: TextInputType.text,
                            ),
                            // Divider(),
                            //Customised add any character using which you want to seprate
                            // ChipTags(
                            //   list: controller.myListCustom,
                            //   chipColor: Colors.black,
                            //   iconColor: Colors.white,
                            //   textColor: Colors.white,
                            //   chipPosition: ChipPosition.above,
                            //   separator: "a",
                            //   createTagOnSubmit: false,
                            //   decoration: InputDecoration(hintText: "Enter Keywords"),
                            //   keyboardType: TextInputType.text,
                            // ),

                            // TextFormField(
                            //   controller: controller.keywordController,
                            //   validator: (value) {
                            //     if (value!.isEmpty) {
                            //       return 'Please Enter Keywords';
                            //     }
                            //     return null;
                            //   },
                            //   onChanged: (value) {
                            //     // employeeController.filterEmp(value);
                            //     // controller.filterItemList(value);
                            //   },
                            //   // autofocus: true,
                            //   style:
                            //       TextStyle(color: Colors.grey.shade900, fontSize: 20),
                            //   decoration: InputDecoration(
                            //     filled: true,
                            //     fillColor: Colors.grey.withOpacity(.2),
                            //     enabledBorder: OutlineInputBorder(
                            //       borderSide: BorderSide(
                            //         color: Colors.grey.shade100,
                            //       ),
                            //       borderRadius: BorderRadius.circular(10),
                            //     ),
                            //     border: OutlineInputBorder(
                            //       borderRadius: BorderRadius.circular(10),
                            //       borderSide: BorderSide(color: Colors.grey.shade100),
                            //     ),
                            //     // prefixIcon: const Icon(Icons.search),
                            //     // suffixIcon: Icon(Icons.visibility_off),
                            //     hintText: 'keywords: study education ',
                            //     hintStyle:
                            //         const TextStyle(color: Colors.grey, fontSize: 15),
                            //   ),
                            // ),

                            SizedBox(
                              height: 5,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // Container(
                                  //   height: 15,
                                  //   width: 15,
                                  //   // color: Colors.amber,
                                  //   color: dialogeController.getCurrentColor,
                                  //   // child: Text(""),
                                  // ),
                                  GetBuilder<CreateaCategoriesController>(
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
                                      Get.defaultDialog(
                                        title: 'Pick a color!',
                                        content: SingleChildScrollView(
                                          child: ColorPicker(
                                            pickerColor:
                                                createaCategoriesController
                                                    .getPickerColor,
                                            onColorChanged:
                                                createaCategoriesController
                                                    .changeColor,
                                          ),
                                          // Use Material color picker:
                                          //
                                          // child: MaterialPicker(
                                          //   pickerColor: pickerColor,
                                          //   onColorChanged: changeColor,
                                          //   showLabel: true, // only on portrait mode
                                          // ),
                                          //
                                          // Use Block color picker:
                                          //
                                          // child: BlockPicker(
                                          //   pickerColor: currentColor,
                                          //   onColorChanged: changeColor,
                                          // ),
                                          //
                                          // child: MultipleChoiceBlockPicker(
                                          //   pickerColors: currentColors,
                                          //   onColorsChanged: changeColors,
                                          // ),
                                        ),
                                        actions: [
                                          TextButton(
                                            // onPressed: () => Get.back(),

                                            onPressed: () => Get.back(),
                                            child: Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            // onPressed: () => Get.back(result: selectedColor),
                                            onPressed: () {
                                              createaCategoriesController
                                                  .updateCurrentColor(
                                                      createaCategoriesController
                                                          .getPickerColor);
                                              Get.back();
                                              // global.showSnackBar(

                                              //   "You Picked",
                                              //   "${createaCategoriesController.getCurrentColor}",
                                              //   duration: Duration(seconds: 3),
                                              // );

                                              // Get.snackbar(
                                              //     "You Picked",
                                              //     backgroundColor:
                                              //         createaCategoriesController.getCurrentColor,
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
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                  backgroundColor: Colors.white,
                  titleStyle: TextStyle(color: Colors.grey),
                  middleTextStyle: TextStyle(color: Colors.grey),
                  actions: [
                    TextButton(
                      onPressed: () {
                        createaCategoriesController.catController.clear();
                        // createaCategoriesController.keywordController.clear();
                        Get.back();
                        // createaCategoriesController.createKeywordList();
                        createaCategoriesController.clearKeywords();
                        // print(
                        //     "ELements of list: ${createaCategoriesController.getKeywordsList.length}");
                        // createaCategoriesController.getKeywordsList.forEach((element) {
                        //   print(element);
                        // });
                      },
                      child: Text('Cancel'),
                    ),
                    ElevatedButton(
                      // onPressed: () => Get.back(result: selectedColor),
                      onPressed: () async {
                        createaCategoriesController.updateCurrentColor(
                            createaCategoriesController.getPickerColor);

                        createaCategoriesController.checkDetails();

                        createaCategoriesController.setCategory(
                            createaCategoriesController.catController.text
                                .toString()
                                .trim());
                        // createaCategoriesController.createKeywordList();

                        try {
                          if (createaCategoriesController.canSendData) {
                            bool s = await ApiHelper.createCategories(
                              createaCategoriesController.token,
                              createaCategoriesController.getCat,
                              createaCategoriesController.getPickerColor
                                  .toString(),
                              createaCategoriesController.getKeywordsList,
                            );
                            // .then((value) {
                            // print("Value : $value");
                            if (s) {
                              Get.back();
                            }
                            // }
                            // );
                          } else {
                            global.showSnackBar(
                                "Ops!", "Some Fields are missing",
                                duration: Duration(seconds: 1));
                          }
                        } catch (e) {
                          Get.back();
                          print(e);
                        } finally {
                          // Get.back();
                          createaCategoriesController.catController.clear();
                          // createaCategoriesController.keywordController.clear();
                          createaCategoriesController.clearKeywords();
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
                )
              : showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Create Categories by def"),
                      content: StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) {
                          return Expanded(
                            child: Form(
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              key: createaCategoriesController
                                  .CheckDetailsFormKey,
                              child: ListView(
                                shrinkWrap: true,
                                children: [
                                  SizedBox(
                                    height: 70,
                                    child: TextFormField(
                                      controller: createaCategoriesController
                                          .catController,
                                      validator: (value) {
                                        if (value?.isEmpty ?? true) {
                                          return 'Please Enter Category';
                                        }
                                        return null;
                                      },
                                      onChanged: (value) {},
                                      style: TextStyle(
                                          color: Colors.grey.shade900,
                                          fontSize: 20),
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: Colors.grey.withOpacity(.2),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade100,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade100),
                                        ),
                                        hintText: 'Text ',
                                        hintStyle: const TextStyle(
                                            color: Colors.grey, fontSize: 15),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  ChipTags(
                                    list: createaCategoriesController
                                        .getKeywordsList,
                                    createTagOnSubmit: true,
                                    chipColor: Colors.black.withOpacity(0.1),
                                    iconColor: Colors.black,
                                    textColor: Colors.black,
                                    chipPosition: ChipPosition.above,
                                    decoration: InputDecoration(
                                        hintText: "Enter Keywords"),
                                    keyboardType: TextInputType.text,
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          height: 15,
                                          width: 15,
                                          color: createaCategoriesController
                                              .getCurrentColor,
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                  title: Text('Pick a color!'),
                                                  content:
                                                      SingleChildScrollView(
                                                    child: ColorPicker(
                                                      pickerColor:
                                                          createaCategoriesController
                                                              .getPickerColor,
                                                      onColorChanged:
                                                          createaCategoriesController
                                                              .changeColor,
                                                    ),
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                              context),
                                                      child: Text('Cancel'),
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        createaCategoriesController
                                                            .updateCurrentColor(
                                                                createaCategoriesController
                                                                    .getPickerColor);
                                                        Navigator.pop(context);
                                                      },
                                                      child: Text('OK'),
                                                    ),
                                                  ],
                                                );
                                              },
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
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            createaCategoriesController.catController.clear();
                            Navigator.pop(context);
                            createaCategoriesController.clearKeywords();
                          },
                          child: Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            createaCategoriesController.updateCurrentColor(
                                createaCategoriesController.getPickerColor);

                            createaCategoriesController.checkDetails();

                            createaCategoriesController.setCategory(
                                createaCategoriesController.catController.text
                                    .toString()
                                    .trim());

                            try {
                              if (createaCategoriesController.canSendData) {
                                bool s = await ApiHelper.createCategories(
                                  createaCategoriesController.token,
                                  createaCategoriesController.getCat,
                                  createaCategoriesController.getPickerColor
                                      .toString(),
                                  createaCategoriesController.getKeywordsList,
                                );
                                if (s) {
                                  Get.back();
                                }
                              } else {
                                global.showSnackBar(
                                    "Ops!", "Some Fields are missing",
                                    duration: Duration(seconds: 1));
                              }
                            } catch (e) {
                              Get.back();
                              print(e);
                            } finally {
                              createaCategoriesController.catController.clear();
                              createaCategoriesController.clearKeywords();
                            }
                          },
                          child: Text('OK'),
                        ),
                      ],
                    );
                  });

          homeController.refreshGetCategoryList();
        },
        icon: const Icon(Icons.playlist_add),
        label: const Text('Add Categories'),
        backgroundColor: Colors.red.shade800,
      ),
      body: GetBuilder<HomeController>(
        builder: (controller) {
          return RefreshIndicator(
            onRefresh: () async {
              controller.refreshGetCategoryList();
            },
            child: ListView(
              physics: AlwaysScrollableScrollPhysics(),
              // primary: true,
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: Material(
                            elevation: 3.5,
                            borderRadius: BorderRadius.circular(10),
                            child: TextField(
                              // controller: employeeController.empFinder,
                              onChanged: (value) {
                                // print(value);
                                controller.filterItemList(value);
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
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade100),
                                ),
                                prefixIcon: const Icon(Icons.search),
                                // suffixIcon: Icon(Icons.visibility_off),
                                hintText: 'Search ',
                                hintStyle: const TextStyle(
                                    color: Colors.grey, fontSize: 15),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: InkWell(
                          onTap: () {
                            Get.defaultDialog(
                              title: "Create Quick Type",
                              // middleText: "to pick image",
                              // textCancel: "Camera",
                              // onCancel: () => pickImage(ImageSource.camera),
                              // textConfirm: "Gallery",
                              // onConfirm: () => pickImage(ImageSource.gallery),
                              content: GetBuilder<QuickAddController>(
                                  builder: (controller) {
                                return Form(
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  key: controller.CheckDetailsFormKey,
                                  child: ListView(
                                    shrinkWrap: true,
                                    children: [
                                      SizedBox(
                                        height: 70,
                                        child: TextFormField(
                                          controller: controller.name,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return 'Please Enter Category';
                                            }
                                            return null;
                                          },
                                          // onChanged: (value) {
                                          //   // employeeController.filterEmp(value);
                                          //   // controller.filterItemList(value);
                                          // },
                                          // autofocus: true,
                                          style: TextStyle(
                                              color: Colors.grey.shade900,
                                              fontSize: 20),
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor:
                                                Colors.grey.withOpacity(.2),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade100,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade100),
                                            ),
                                            // prefixIcon: const Icon(Icons.search),
                                            // suffixIcon: Icon(Icons.visibility_off),
                                            hintText: 'Text ',
                                            hintStyle: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 15),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                    ],
                                  ),
                                );
                              }),

                              backgroundColor: Colors.white,
                              titleStyle: TextStyle(color: Colors.grey),
                              middleTextStyle: TextStyle(color: Colors.grey),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    quickAddController.updateName("");
                                    Get.back();
                                  },
                                  child: Text('Cancel'),
                                ),
                                ElevatedButton(
                                  // onPressed: () => Get.back(result: selectedColor),
                                  onPressed: () async {
                                    // quickAddController.updateCurrentColor(
                                    //     dialogeController.getPickerColor);

                                    quickAddController.checkDetails();

                                    // quickAddController.setCategory(
                                    //     quickAddController.catController.text
                                    //         .toString()
                                    //         .trim());
                                    String textToSend = quickAddController
                                        .name.text
                                        .toString()
                                        .trim();
                                    try {
                                      if (quickAddController.canSendData) {
                                        await ApiHelper.addQuickType(
                                                quickAddController.token,
                                                textToSend
                                                // quickAddController.getCat,
                                                // quickAddController.getPickerColor
                                                //     .toString(),
                                                )
                                            .then((value) {
                                          if (value) {
                                            print("=====> INSIDE TRUE <=====");
                                            // global.showSnackBar(
                                            //     "Hurrah!", "Quick Type Added",
                                            //     duration: Duration(seconds: 1));
                                            Get.back();
                                          }
                                        });
                                        // Get.back();
                                      } else {
                                        global.showSnackBar(
                                            "Ops!", "Some Fields are missing",
                                            duration: Duration(seconds: 1));
                                      }
                                    } catch (e) {
                                      print(e.toString());
                                      Get.back();
                                    }

                                    quickAddController.updateName("");

                                    // quickAddController.canSendData
                                    //     ? await ApiHelper.addQuickType(
                                    //             quickAddController.token,
                                    //             textToSend
                                    //             // quickAddController.getCat,
                                    //             // quickAddController.getPickerColor
                                    //             //     .toString(),
                                    //             )
                                    //         .then((value) {
                                    //         if (value) {
                                    //           Get.back();
                                    //         }
                                    //       })
                                    //     : global.showSnackBar(
                                    //         "Ops!", "Some Fields are missing",
                                    //         duration: Duration(seconds: 1));

                                    // Get.back();
                                    // global.showSnackBar(

                                    //   "You Picked",
                                    //   "${dialogeController.getCurrentColor}",
                                    //   duration: Duration(seconds: 3),
                                    // );
                                    // Get.back();

                                    // Get.snackbar(
                                    //     "You Picked",
                                    //     backgroundColor:
                                    //         dialogeController.getCurrentColor,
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
                          child: Container(
                            height: 30,
                            width: 40,
                            // color: Colors.black,
                            child: Icon(
                              Icons.add,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Column(
                  // primary: true,
                  // shrinkWrap: true,
                  children: [
                    GetBuilder<HomeController>(builder: (controller) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              controller.changeOnClick("all");
                              // controller.filterItemList("all");
                            },
                            child: Text(
                              "All",
                              style: TextStyle(
                                color: controller.getOnClicked == "all"
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              controller.changeOnClick("cat");
                              // controller.filterItemList("cat");
                            },
                            child: Text(
                              "Categories",
                              style: TextStyle(
                                color: controller.getOnClicked == "cat"
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              controller.changeOnClick("dia");
                              // controller.filterItemList("dia");
                            },
                            child: Text(
                              "Dialogues",
                              style: TextStyle(
                                color: controller.getOnClicked == "dia"
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              // controller.changeOnClick("quickAdd");
                              List lst = await ApiHelper.getQuickType(
                                  controller.token);
                              quickAddController.setQuickAddList(lst);
                              quickAddController.getItemList.forEach((element) {
                                print(element["content"]);
                              });
                              Get.to(() => QuickAddView());
                              // controller.filterItemList("quickAdd");
                            },
                            child: Text(
                              "Quick Link",
                              style: TextStyle(
                                color: controller.getOnClicked == "quickAdd"
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                        ],
                      );
                    }),
                    // controller.getOnClicked == "quickAdd"
                    //     ? Text("data")
                    //     :
                    homeController.getFilteredItem.isEmpty
                        ? GridView.builder(
                            shrinkWrap: true, // new line
                            itemCount: homeController.getItem.length,

                            itemBuilder: (context, index) {
                              return homeController.getItem.isEmpty
                                  ? Text(
                                      "No Item Found",
                                      style: TextStyle(color: Colors.black),
                                    )
                                  : GestureDetector(
                                      onLongPress: () async {
                                        bool apiResp = false;
                                        homeController.highlightTrue();

                                        homeController.highlightThis(
                                            homeController.getItem[index].id
                                                .toString());
                                        // Getx Dialogue Box for app
                                        Get.width < 400
                                            ? await Get.defaultDialog(
                                                title:
                                                    "${homeController.getItem[index].name.toString()}",
                                                content: Text(
                                                    "Do you want to delete or edit?"),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () async {
                                                      // Get.find<BottomNavController>().changePage(BnbItem.home);

                                                      // setting cat name
                                                      updateCategoriesController
                                                              .catController
                                                              .text =
                                                          homeController
                                                              .getItem[index]
                                                              .name;

                                                      // setting key list
                                                      updateCategoriesController
                                                          .setKeywordList(
                                                              homeController
                                                                  .getItem[
                                                                      index]
                                                                  .keywords);

                                                      // updateCategoriesController
                                                      //     .changeColor(
                                                      //         ColorUtils.fromString(
                                                      //             homeController
                                                      //                 .getItem[index]
                                                      //                 .styles[1]
                                                      //                 .value
                                                      //                 .toString()));

                                                      // // setting colors
                                                      // updateCategoriesController
                                                      //     .updateCurrentColor(
                                                      //         ColorUtils.fromString(
                                                      //             homeController
                                                      //                 .getItem[index]
                                                      //                 .styles[1]
                                                      //                 .value
                                                      //                 .toString()));

                                                      await Get.defaultDialog(
                                                        barrierDismissible:
                                                            false,
                                                        title:
                                                            "Update Categories",
                                                        // middleText: "to pick image",
                                                        // textCancel: "Camera",
                                                        // onCancel: () => pickImage(ImageSource.camera),
                                                        // textConfirm: "Gallery",
                                                        // onConfirm: () => pickImage(ImageSource.gallery),
                                                        content: GetBuilder<
                                                                UpdateCategoriesController>(
                                                            builder:
                                                                (controller) {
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
                                                            onWillPop:
                                                                () async =>
                                                                    false,
                                                            child: Expanded(
                                                              child: Form(
                                                                autovalidateMode:
                                                                    AutovalidateMode
                                                                        .onUserInteraction,
                                                                key: updateCategoriesController
                                                                    .CheckDetailsFormKey,
                                                                child: ListView(
                                                                  shrinkWrap:
                                                                      true,
                                                                  children: [
                                                                    SizedBox(
                                                                      height:
                                                                          70,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            updateCategoriesController.catController,
                                                                        validator:
                                                                            (value) {
                                                                          if (value!
                                                                              .isEmpty) {
                                                                            return 'Please Enter Category';
                                                                          }
                                                                          return null;
                                                                        },
                                                                        onChanged:
                                                                            (value) {
                                                                          // employeeController.filterEmp(value);
                                                                          // controller.filterItemList(value);
                                                                        },
                                                                        // autofocus: true,
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.grey.shade900,
                                                                            fontSize: 20),
                                                                        decoration:
                                                                            InputDecoration(
                                                                          filled:
                                                                              true,
                                                                          fillColor: Colors
                                                                              .grey
                                                                              .withOpacity(.2),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Colors.grey.shade100,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(10),
                                                                          ),
                                                                          border:
                                                                              OutlineInputBorder(
                                                                            borderRadius:
                                                                                BorderRadius.circular(10),
                                                                            borderSide:
                                                                                BorderSide(color: Colors.grey.shade100),
                                                                          ),
                                                                          // prefixIcon: const Icon(Icons.search),
                                                                          // suffixIcon: Icon(Icons.visibility_off),
                                                                          hintText:
                                                                              'Text ',
                                                                          hintStyle: const TextStyle(
                                                                              color: Colors.grey,
                                                                              fontSize: 15),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      width: 10,
                                                                    ),
                                                                    ChipTags(
                                                                      list: updateCategoriesController
                                                                          .getKeywordsList,
                                                                      createTagOnSubmit:
                                                                          true,
                                                                      chipColor: Colors
                                                                          .black
                                                                          .withOpacity(
                                                                              0.1),
                                                                      iconColor:
                                                                          Colors
                                                                              .black,
                                                                      textColor:
                                                                          Colors
                                                                              .black,
                                                                      chipPosition:
                                                                          ChipPosition
                                                                              .above,
                                                                      decoration:
                                                                          InputDecoration(
                                                                              hintText: "Enter Keywords"),
                                                                      keyboardType:
                                                                          TextInputType
                                                                              .text,
                                                                    ),
                                                                    SizedBox(
                                                                      height: 5,
                                                                    ),
                                                                    Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .centerRight,
                                                                      child:
                                                                          Row(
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
                                                                              UpdateCategoriesController>(
                                                                            builder:
                                                                                (controller) {
                                                                              return Container(
                                                                                height: 15,
                                                                                width: 15,
                                                                                // color: Colors.amber,
                                                                                color: updateCategoriesController.getCurrentColor,
                                                                                // child: Text(""),
                                                                              );
                                                                            },
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                10,
                                                                          ),
                                                                          InkWell(
                                                                            onTap:
                                                                                () {
                                                                              Get.defaultDialog(
                                                                                title: 'Pick a color!',
                                                                                content: SingleChildScrollView(
                                                                                  child: ColorPicker(
                                                                                    pickerColor: updateCategoriesController.getPickerColor,
                                                                                    onColorChanged: updateCategoriesController.changeColor,
                                                                                  ),
                                                                                ),
                                                                                actions: [
                                                                                  TextButton(
                                                                                    // onPressed: () => Get.back(),

                                                                                    onPressed: () {
                                                                                      Get.back();
                                                                                    },
                                                                                    child: Text('Cancel'),
                                                                                  ),
                                                                                  ElevatedButton(
                                                                                    // onPressed: () => Get.back(result: selectedColor),
                                                                                    onPressed: () {
                                                                                      // controller.updateCurrentColor(controller.getUpdateColor);

                                                                                      updateCategoriesController.updateCurrentColor(updateCategoriesController.getPickerColor);
                                                                                      // print("=====>>>>>> Picked Color : ${controller.getUpdateColor}");
                                                                                      Get.back();
                                                                                    },
                                                                                    // },
                                                                                    child: Text('OK'),
                                                                                  ),
                                                                                ],
                                                                              );
                                                                            },
                                                                            child:
                                                                                Text(
                                                                              "Choose Color",
                                                                              style: TextStyle(
                                                                                color: Colors.grey.shade700,
                                                                                fontWeight: FontWeight.w500,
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

                                                        backgroundColor:
                                                            Colors.white,
                                                        titleStyle: TextStyle(
                                                            color: Colors.grey),
                                                        middleTextStyle:
                                                            TextStyle(
                                                                color: Colors
                                                                    .grey),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () {
                                                              updateCategoriesController
                                                                  .catController
                                                                  .clear();
                                                              // dialogeController.keywordController.clear();
                                                              Get.back();
                                                              // dialogeController.createKeywordList();
                                                              updateCategoriesController
                                                                  .clearKeywords();

                                                              // setting cat name
                                                              updateCategoriesController
                                                                      .catController
                                                                      .text =
                                                                  homeController
                                                                      .getItem[
                                                                          index]
                                                                      .name;

                                                              // setting key list
                                                              updateCategoriesController.setKeywordList(
                                                                  homeController
                                                                      .getItem[
                                                                          index]
                                                                      .keywords);
                                                            },
                                                            child:
                                                                Text('Cancel'),
                                                          ),
                                                          ElevatedButton(
                                                            // onPressed: () => Get.back(result: selectedColor),
                                                            onPressed:
                                                                () async {
                                                              String
                                                                  categoryId =
                                                                  homeController
                                                                      .getItem[
                                                                          index]
                                                                      .id;

                                                              updateCategoriesController
                                                                  .updateCurrentColor(
                                                                      updateCategoriesController
                                                                          .getPickerColor);

                                                              updateCategoriesController
                                                                  .checkDetails();

                                                              updateCategoriesController.setCategory(
                                                                  updateCategoriesController
                                                                      .catController
                                                                      .text
                                                                      .toString()
                                                                      .trim());
                                                              // updateCategoriesController.createKeywordList();

                                                              try {
                                                                if (updateCategoriesController
                                                                    .canSendData) {
                                                                  apiResp = await ApiHelper.updateCategories(
                                                                      updateCategoriesController
                                                                          .token,
                                                                      updateCategoriesController
                                                                          .getCat,
                                                                      updateCategoriesController
                                                                          .getPickerColor
                                                                          .toString(),
                                                                      updateCategoriesController
                                                                          .getKeywordsList,
                                                                      categoryId);
                                                                  // .then((value) {
                                                                  // print("Value : $value");
                                                                  if (apiResp) {
                                                                    Get.back();
                                                                  }
                                                                  // }
                                                                  // );
                                                                } else {
                                                                  global.showSnackBar(
                                                                      "Ops!",
                                                                      "Some Fields are missing",
                                                                      duration: Duration(
                                                                          seconds:
                                                                              1));
                                                                }
                                                              } catch (e) {
                                                                Get.back();
                                                                print(e);
                                                              } finally {
                                                                // Get.back();
                                                                updateCategoriesController
                                                                    .catController
                                                                    .clear();
                                                                // updateCategoriesController.keywordController.clear();
                                                                updateCategoriesController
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
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      backgroundColor:
                                                          Colors.red.shade700,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                    ),
                                                    onPressed: () async {
                                                      // ApiHelper.deleteCategories();
                                                      print("INside delete");
                                                      try {
                                                        String categoryId =
                                                            homeController
                                                                .getItem[index]
                                                                .id;

                                                        // if (createaCategoriesController
                                                        //     .canSendData) {
                                                        apiResp = await ApiHelper.deleteCategories(
                                                            createaCategoriesController
                                                                .token,
                                                            createaCategoriesController
                                                                .getCat,
                                                            createaCategoriesController
                                                                .getPickerColor
                                                                .toString(),
                                                            createaCategoriesController
                                                                .getKeywordsList,
                                                            categoryId);
                                                        // .then((value) {
                                                        // print("Value : $value");
                                                        if (apiResp) {
                                                          homeController
                                                              .removeItem(
                                                                  categoryId);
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
                                                        createaCategoriesController
                                                            .catController
                                                            .clear();
                                                        // createaCategoriesController.keywordController.clear();
                                                        createaCategoriesController
                                                            .clearKeywords();
                                                      }
                                                      Get.back();
                                                    },
                                                    // },
                                                    child: Text('Delete'),
                                                  ),
                                                ],
                                              )
                                            // Default Dialogue box for web
                                            : await showDialog(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return AlertDialog(
                                                    title: Text(
                                                        "${homeController.getItem[index].name.toString()}"),
                                                    content: Text(
                                                        "Do you want to delete or edit?"),
                                                    actions: <Widget>[
                                                      TextButton(
                                                        onPressed: () async {
                                                          updateCategoriesController
                                                                  .catController
                                                                  .text =
                                                              homeController
                                                                  .getItem[
                                                                      index]
                                                                  .name;

                                                          updateCategoriesController
                                                              .setKeywordList(
                                                                  homeController
                                                                      .getItem[
                                                                          index]
                                                                      .keywords);
                                                          await showDialog(
                                                            context: context,
                                                            barrierDismissible:
                                                                false,
                                                            builder:
                                                                (BuildContext
                                                                    context) {
                                                              return AlertDialog(
                                                                title: Text(
                                                                    "Update Categories"),
                                                                content: GetBuilder<
                                                                    UpdateCategoriesController>(
                                                                  builder:
                                                                      (controller) {
                                                                    return WillPopScope(
                                                                      onWillPop:
                                                                          () async =>
                                                                              false,
                                                                      child:
                                                                          Expanded(
                                                                        child:
                                                                            Form(
                                                                          autovalidateMode:
                                                                              AutovalidateMode.onUserInteraction,
                                                                          key: updateCategoriesController
                                                                              .CheckDetailsFormKey,
                                                                          child:
                                                                              ListView(
                                                                            shrinkWrap:
                                                                                true,
                                                                            children: [
                                                                              SizedBox(
                                                                                height: 70,
                                                                                child: TextFormField(
                                                                                  controller: updateCategoriesController.catController,
                                                                                  validator: (value) {
                                                                                    if (value?.isEmpty ?? true) {
                                                                                      return 'Please Enter Category';
                                                                                    }
                                                                                    return null;
                                                                                  },
                                                                                  onChanged: (value) {},
                                                                                  // autofocus: true,
                                                                                  style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                                                                                  decoration: InputDecoration(
                                                                                    filled: true,
                                                                                    fillColor: Colors.grey.withOpacity(.2),
                                                                                    enabledBorder: OutlineInputBorder(
                                                                                      borderSide: BorderSide(color: Colors.grey.shade100),
                                                                                      borderRadius: BorderRadius.circular(10),
                                                                                    ),
                                                                                    border: OutlineInputBorder(
                                                                                      borderRadius: BorderRadius.circular(10),
                                                                                      borderSide: BorderSide(color: Colors.grey.shade100),
                                                                                    ),
                                                                                    hintText: 'Text ',
                                                                                    hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              SizedBox(
                                                                                width: 10,
                                                                              ),
                                                                              ChipTags(
                                                                                list: updateCategoriesController.getKeywordsList,
                                                                                createTagOnSubmit: true,
                                                                                chipColor: Colors.black.withOpacity(0.1),
                                                                                iconColor: Colors.black,
                                                                                textColor: Colors.black,
                                                                                chipPosition: ChipPosition.above,
                                                                                decoration: InputDecoration(hintText: "Enter Keywords"),
                                                                                keyboardType: TextInputType.text,
                                                                              ),
                                                                              SizedBox(
                                                                                height: 5,
                                                                              ),
                                                                              Align(
                                                                                alignment: Alignment.centerRight,
                                                                                child: Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                                                  children: [
                                                                                    GetBuilder<UpdateCategoriesController>(
                                                                                      builder: (controller) {
                                                                                        return Container(
                                                                                          height: 15,
                                                                                          width: 15,
                                                                                          color: updateCategoriesController.getCurrentColor,
                                                                                        );
                                                                                      },
                                                                                    ),
                                                                                    SizedBox(
                                                                                      width: 10,
                                                                                    ),
                                                                                    InkWell(
                                                                                      // on tap 0

                                                                                      onTap: () {
                                                                                        Get.defaultDialog(
                                                                                          title: 'Pick a color!',
                                                                                          content: SingleChildScrollView(
                                                                                            child: ColorPicker(
                                                                                              pickerColor: updateCategoriesController.getPickerColor,
                                                                                              onColorChanged: updateCategoriesController.changeColor,
                                                                                            ),
                                                                                          ),
                                                                                          actions: [
                                                                                            TextButton(
                                                                                              onPressed: () {
                                                                                                Get.back();
                                                                                              },
                                                                                              child: Text('Cancel'),
                                                                                            ),
                                                                                            ElevatedButton(
                                                                                              onPressed: () {
                                                                                                updateCategoriesController.updateCurrentColor(updateCategoriesController.getPickerColor);
                                                                                                Get.back();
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
                                                                              )
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                                actions: [
                                                                  TextButton(
                                                                    onPressed:
                                                                        () {
                                                                      updateCategoriesController
                                                                          .catController
                                                                          .clear();
                                                                      Get.back();
                                                                      updateCategoriesController
                                                                          .clearKeywords();
                                                                      updateCategoriesController
                                                                              .catController
                                                                              .text =
                                                                          homeController
                                                                              .getItem[index]
                                                                              .name;
                                                                      updateCategoriesController.setKeywordList(homeController
                                                                          .getItem[
                                                                              index]
                                                                          .keywords);
                                                                    },
                                                                    child: Text(
                                                                        'Cancel'),
                                                                  ),
                                                                  ElevatedButton(
                                                                    onPressed:
                                                                        () async {
                                                                      String
                                                                          categoryId =
                                                                          homeController
                                                                              .getItem[index]
                                                                              .id;

                                                                      updateCategoriesController
                                                                          .updateCurrentColor(
                                                                              updateCategoriesController.getPickerColor);

                                                                      updateCategoriesController
                                                                          .checkDetails();

                                                                      updateCategoriesController.setCategory(updateCategoriesController
                                                                          .catController
                                                                          .text
                                                                          .toString()
                                                                          .trim());

                                                                      try {
                                                                        if (updateCategoriesController
                                                                            .canSendData) {
                                                                          apiResp = await ApiHelper.updateCategories(
                                                                              updateCategoriesController.token,
                                                                              updateCategoriesController.getCat,
                                                                              updateCategoriesController.getPickerColor.toString(),
                                                                              updateCategoriesController.getKeywordsList,
                                                                              categoryId);
                                                                          if (apiResp) {
                                                                            Get.back();
                                                                          }
                                                                        } else {
                                                                          global.showSnackBar(
                                                                              "Ops!",
                                                                              "Some Fields are missing",
                                                                              duration: Duration(seconds: 1));
                                                                        }
                                                                      } catch (e) {
                                                                        Get.back();
                                                                        print(
                                                                            e);
                                                                      } finally {
                                                                        updateCategoriesController
                                                                            .catController
                                                                            .clear();
                                                                        updateCategoriesController
                                                                            .clearKeywords();
                                                                      }
                                                                    },
                                                                    child: Text(
                                                                        'OK'),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          );

                                                          Get.back();
                                                        },
                                                        child: Text('Edit'),
                                                      ),
                                                      ElevatedButton(
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor:
                                                              Colors
                                                                  .red.shade700,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                        ),
                                                        onPressed: () async {
                                                          print(
                                                              "INside delete");
                                                          try {
                                                            String categoryId =
                                                                homeController
                                                                    .getItem[
                                                                        index]
                                                                    .id;

                                                            apiResp = await ApiHelper.deleteCategories(
                                                                createaCategoriesController
                                                                    .token,
                                                                createaCategoriesController
                                                                    .getCat,
                                                                createaCategoriesController
                                                                    .getPickerColor
                                                                    .toString(),
                                                                createaCategoriesController
                                                                    .getKeywordsList,
                                                                categoryId);
                                                            if (apiResp) {
                                                              homeController
                                                                  .removeItem(
                                                                      categoryId);
                                                              Get.back();
                                                            }
                                                          } catch (e) {
                                                            Get.back();
                                                            print(e);
                                                          } finally {
                                                            createaCategoriesController
                                                                .catController
                                                                .clear();
                                                            createaCategoriesController
                                                                .clearKeywords();
                                                          }
                                                          Navigator.of(context)
                                                              .pop();
                                                        },
                                                        child: Text('Delete'),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );

                                        homeController.highlightFalse();

                                        homeController.highlightNone();

                                        Get.back();

                                        if (apiResp) {
                                          global.showSnackBar(
                                              "Success!", "Changes Made",
                                              duration: Duration(seconds: 1));
                                        } else {
                                          global.showSnackBar(
                                              "Failed!", "Failed to update!",
                                              duration: Duration(seconds: 1));
                                        }

                                        homeController.refreshGetCategoryList();
                                      },
                                      onTap: () async {
                                        List<SubCategory> subCategoryList =
                                            await ApiHelper.getSubCategories(
                                                controller.token,
                                                homeController.getItem[index].id
                                                    .toString());

                                        subCategoryList.forEach((element) {
                                          // print(element.name);
                                          // print(element.id);
                                          // print(element.styles.toString());
                                        });
                                        var foo = Get.put(
                                            ViewSubCategoriesController());
                                        Get.find<ViewSubCategoriesController>()
                                            .setCategoryHeading(homeController
                                                .getItem[index].name
                                                .toString());
                                        Get.find<ViewSubCategoriesController>()
                                            .setCategoryId(homeController
                                                .getItem[index].id
                                                .toString());
                                        Get.find<ViewSubCategoriesController>()
                                            .updateList(subCategoryList);
                                        Get.toNamed(Routes.VIEWSUBCATEGORIES);
                                        // Get.offNamed(Routes.VIEWSUBCATEGORIES);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            right: 10.0, left: 10.0),
                                        child: Stack(
                                          children: [
                                            if (homeController
                                                    .getIsHighLighted &&
                                                homeController
                                                        .getItem[index].id ==
                                                    homeController
                                                        .getHighlightedItem)
                                              Positioned(
                                                top: 20,
                                                right: 6,
                                                child: Center(
                                                  child: Icon(
                                                    Icons.check,
                                                    color: Colors.blue,
                                                    size: 30,
                                                  ),
                                                ),
                                              ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 18.0),
                                              child: Container(
                                                // height: 120,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(8.0),
                                                  ),
                                                  // color: Colors.[100],
                                                  border: Border.all(
                                                    // color: Colors.blue,
                                                    color:
                                                        ColorUtils.fromString(
                                                            homeController
                                                                .getItem[index]
                                                                .styles[1]
                                                                .value
                                                                .toString()),
                                                    width: 3,
                                                  ),
                                                ),
                                                padding:
                                                    const EdgeInsets.all(15),
                                                child: Center(
                                                  child: Text(homeController
                                                      .getItem[index].name
                                                      .toString()),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                            },
                            primary: false,
                            // padding: const EdgeInsets.all(5),
                            padding: EdgeInsets.zero,
                            gridDelegate: Get.width > 450
                                ? SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 12,
                                    mainAxisSpacing: 0.0,
                                    crossAxisSpacing: 0.0,
                                  )
                                : SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 0.0,
                                    crossAxisSpacing: 0.0,
                                  ),
                            // gridDelegate:
                            //     SliverGridDelegateWithFixedCrossAxisCount(
                            //         crossAxisCount: 2),
                          )
                        : GridView.builder(
                            shrinkWrap: true, // new line
                            itemCount: homeController.getFilteredItem.length,
                            itemBuilder: (context, index) {
                              return homeController.getFilteredItem.isEmpty
                                  ? Text(
                                      "No Item Found",
                                      style: TextStyle(color: Colors.black),
                                    )
                                  : GestureDetector(
                                      onLongPress: () async {
                                        bool apiResp = false;
                                        homeController.highlightTrue();

                                        homeController.highlightThis(
                                            homeController
                                                .getFilteredItem[index].id
                                                .toString());
                                        await Get.defaultDialog(
                                          title:
                                              "${homeController.getFilteredItem[index].name.toString()}",
                                          content: Text(
                                              "Do you want to delete or edit?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () async {
                                                // Get.find<BottomNavController>().changePage(BnbItem.home);

                                                await Get.defaultDialog(
                                                  barrierDismissible: false,
                                                  title: "Update Categories",
                                                  // middleText: "to pick image",
                                                  // textCancel: "Camera",
                                                  // onCancel: () => pickImage(ImageSource.camera),
                                                  // textConfirm: "Gallery",
                                                  // onConfirm: () => pickImage(ImageSource.gallery),
                                                  content: GetBuilder<
                                                          UpdateCategoriesController>(
                                                      builder: (controller) {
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
                                                      onWillPop: () async =>
                                                          false,
                                                      child: Expanded(
                                                        child: Form(
                                                          autovalidateMode:
                                                              AutovalidateMode
                                                                  .onUserInteraction,
                                                          key: updateCategoriesController
                                                              .CheckDetailsFormKey,
                                                          child: ListView(
                                                            shrinkWrap: true,
                                                            children: [
                                                              SizedBox(
                                                                height: 70,
                                                                child:
                                                                    TextFormField(
                                                                  controller:
                                                                      updateCategoriesController
                                                                          .catController,
                                                                  validator:
                                                                      (value) {
                                                                    if (value!
                                                                        .isEmpty) {
                                                                      return 'Please Enter Category';
                                                                    }
                                                                    return null;
                                                                  },
                                                                  onChanged:
                                                                      (value) {
                                                                    // employeeController.filterEmp(value);
                                                                    // controller.filterItemList(value);
                                                                  },
                                                                  // autofocus: true,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .grey
                                                                          .shade900,
                                                                      fontSize:
                                                                          20),
                                                                  decoration:
                                                                      InputDecoration(
                                                                    filled:
                                                                        true,
                                                                    fillColor: Colors
                                                                        .grey
                                                                        .withOpacity(
                                                                            .2),
                                                                    enabledBorder:
                                                                        OutlineInputBorder(
                                                                      borderSide:
                                                                          BorderSide(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade100,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10),
                                                                    ),
                                                                    border:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10),
                                                                      borderSide: BorderSide(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade100),
                                                                    ),
                                                                    // prefixIcon: const Icon(Icons.search),
                                                                    // suffixIcon: Icon(Icons.visibility_off),
                                                                    hintText:
                                                                        'Text ',
                                                                    hintStyle: const TextStyle(
                                                                        color: Colors
                                                                            .grey,
                                                                        fontSize:
                                                                            15),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 10,
                                                              ),
                                                              ChipTags(
                                                                list: updateCategoriesController
                                                                    .getKeywordsList,
                                                                createTagOnSubmit:
                                                                    true,
                                                                chipColor: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.1),
                                                                iconColor:
                                                                    Colors
                                                                        .black,
                                                                textColor:
                                                                    Colors
                                                                        .black,
                                                                chipPosition:
                                                                    ChipPosition
                                                                        .above,
                                                                decoration:
                                                                    InputDecoration(
                                                                        hintText:
                                                                            "Enter Keywords"),
                                                                keyboardType:
                                                                    TextInputType
                                                                        .text,
                                                              ),
                                                              SizedBox(
                                                                height: 5,
                                                              ),
                                                              Align(
                                                                alignment: Alignment
                                                                    .centerRight,
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    // Container(
                                                                    //   height: 15,
                                                                    //   width: 15,
                                                                    //   // color: Colors.amber,
                                                                    //   color: dialogeController.getCurrentColor,
                                                                    //   // child: Text(""),
                                                                    // ),
                                                                    GetBuilder<
                                                                        UpdateCategoriesController>(
                                                                      builder:
                                                                          (controller) {
                                                                        return Container(
                                                                          height:
                                                                              15,
                                                                          width:
                                                                              15,
                                                                          // color: Colors.amber,
                                                                          color:
                                                                              updateCategoriesController.getCurrentColor,
                                                                          // child: Text(""),
                                                                        );
                                                                      },
                                                                    ),
                                                                    SizedBox(
                                                                      width: 10,
                                                                    ),
                                                                    InkWell(
                                                                      onTap:
                                                                          () {
                                                                        Get.defaultDialog(
                                                                          title:
                                                                              'Pick a color!',
                                                                          content:
                                                                              SingleChildScrollView(
                                                                            child:
                                                                                ColorPicker(
                                                                              pickerColor: updateCategoriesController.getPickerColor,
                                                                              onColorChanged: updateCategoriesController.changeColor,
                                                                            ),
                                                                          ),
                                                                          actions: [
                                                                            TextButton(
                                                                              // onPressed: () => Get.back(),

                                                                              onPressed: () {
                                                                                Get.back();
                                                                              },
                                                                              child: Text('Cancel'),
                                                                            ),
                                                                            ElevatedButton(
                                                                              // onPressed: () => Get.back(result: selectedColor),
                                                                              onPressed: () {
                                                                                // controller.updateCurrentColor(controller.getUpdateColor);

                                                                                updateCategoriesController.updateCurrentColor(updateCategoriesController.getPickerColor);
                                                                                // print("=====>>>>>> Picked Color : ${controller.getUpdateColor}");
                                                                                Get.back();
                                                                              },
                                                                              // },
                                                                              child: Text('OK'),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      },
                                                                      child:
                                                                          Text(
                                                                        "Choose Color",
                                                                        style:
                                                                            TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade700,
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
                                                  titleStyle: TextStyle(
                                                      color: Colors.grey),
                                                  middleTextStyle: TextStyle(
                                                      color: Colors.grey),
                                                  actions: [
                                                    // TextButton(
                                                    //   onPressed: () {
                                                    //     dialogeController
                                                    //         .catController
                                                    //         .clear();
                                                    //     // dialogeController.keywordController.clear();
                                                    //     Get.back();
                                                    //     // dialogeController.createKeywordList();
                                                    //     dialogeController
                                                    //         .clearKeywords();

                                                    //     // setting cat name
                                                    //     updateCategoriesController
                                                    //             .catController
                                                    //             .text =
                                                    //         homeController
                                                    //             .getItem[index]
                                                    //             .name;

                                                    //     // setting key list
                                                    //     updateCategoriesController
                                                    //         .setKeywordList(
                                                    //             homeController
                                                    //                 .getItem[
                                                    //                     index]
                                                    //                 .keywords);

                                                    //     // print(
                                                    //     //     "ELements of list: ${dialogeController.getKeywordsList.length}");
                                                    //     // dialogeController.getKeywordsList.forEach((element) {
                                                    //     //   print(element);
                                                    //     // });
                                                    //   },
                                                    //   child: Text('Cancel'),
                                                    // ),
                                                    ElevatedButton(
                                                      // onPressed: () => Get.back(result: selectedColor),
                                                      onPressed: () async {
                                                        String categoryId =
                                                            homeController
                                                                .getFilteredItem[
                                                                    index]
                                                                .id;
                                                        updateCategoriesController
                                                            .updateCurrentColor(
                                                                updateCategoriesController
                                                                    .getPickerColor);

                                                        updateCategoriesController
                                                            .checkDetails();

                                                        updateCategoriesController
                                                            .setCategory(
                                                                updateCategoriesController
                                                                    .catController
                                                                    .text
                                                                    .toString()
                                                                    .trim());
                                                        // updateCategoriesController.createKeywordList();

                                                        try {
                                                          if (updateCategoriesController
                                                              .canSendData) {
                                                            apiResp = await ApiHelper.updateCategories(
                                                                updateCategoriesController
                                                                    .token,
                                                                updateCategoriesController
                                                                    .getCat,
                                                                updateCategoriesController
                                                                    .getPickerColor
                                                                    .toString(),
                                                                updateCategoriesController
                                                                    .getKeywordsList,
                                                                categoryId);
                                                            // .then((value) {
                                                            // print("Value : $value");
                                                            if (apiResp) {
                                                              Get.back();
                                                              // Get.back();

                                                              // global.showSnackBar(
                                                              //     "Success!",
                                                              //     "Category Updated",
                                                              //     duration:
                                                              //         Duration(
                                                              //             seconds:
                                                              //                 1));
                                                            }
                                                            // }
                                                            // );
                                                          } else {
                                                            global.showSnackBar(
                                                                "Ops!",
                                                                "Some Fields are missing",
                                                                duration:
                                                                    Duration(
                                                                        seconds:
                                                                            1));
                                                          }
                                                        } catch (e) {
                                                          Get.back();
                                                          print(e);
                                                        } finally {
                                                          // Get.back();
                                                          updateCategoriesController
                                                              .catController
                                                              .clear();
                                                          // updateCategoriesController.keywordController.clear();
                                                          updateCategoriesController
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
                                                backgroundColor:
                                                    Colors.red.shade700,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                              onPressed: () async {
                                                // ApiHelper.deleteCategories();
                                                print("INside delete");
                                                try {
                                                  String categoryId =
                                                      homeController
                                                          .getFilteredItem[
                                                              index]
                                                          .id;

                                                  // if (createaCategoriesController
                                                  //     .canSendData) {
                                                  apiResp = await ApiHelper.deleteCategories(
                                                      createaCategoriesController
                                                          .token,
                                                      createaCategoriesController
                                                          .getCat,
                                                      createaCategoriesController
                                                          .getPickerColor
                                                          .toString(),
                                                      createaCategoriesController
                                                          .getKeywordsList,
                                                      categoryId);
                                                  // .then((value) {
                                                  // print("Value : $value");
                                                  if (apiResp) {
                                                    homeController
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
                                                  createaCategoriesController
                                                      .catController
                                                      .clear();
                                                  // createaCategoriesController.keywordController.clear();
                                                  createaCategoriesController
                                                      .clearKeywords();
                                                }
                                                Get.back();
                                              },
                                              // },
                                              child: Text('Delete'),
                                            ),
                                          ],
                                        );

                                        homeController.highlightFalse();

                                        homeController.highlightNone();

                                        if (apiResp) {
                                          global.showSnackBar("Success!",
                                              "Sub Category Updated",
                                              duration: Duration(seconds: 1));
                                        } else {
                                          global.showSnackBar(
                                              "Failed!", "Failed to update!",
                                              duration: Duration(seconds: 1));
                                        }
                                        homeController.refreshGetCategoryList();
                                        // ApiHelper.logout();
                                      },
                                      onTap: () async {
                                        List<SubCategory> subCategoryList =
                                            await ApiHelper.getSubCategories(
                                                controller.token,
                                                homeController
                                                    .getFilteredItem[index].id
                                                    .toString());

                                        subCategoryList.forEach((element) {
                                          print(element.name);
                                          print(element.id);
                                          print(element.styles.toString());
                                        });
                                        var foo = Get.put(
                                            ViewSubCategoriesController());
                                        Get.find<ViewSubCategoriesController>()
                                            .setCategoryHeading(homeController
                                                .getFilteredItem[index].name
                                                .toString());
                                        Get.find<ViewSubCategoriesController>()
                                            .updateList(subCategoryList);
                                        Get.toNamed(Routes.VIEWSUBCATEGORIES);
                                        // Get.offNamed(Routes.VIEWSUBCATEGORIES);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            right: 10.0, left: 10.0),
                                        child: Stack(
                                          children: [
                                            homeController.getIsHighLighted &&
                                                    homeController
                                                            .getFilteredItem[
                                                                index]
                                                            .id ==
                                                        homeController
                                                            .getHighlightedItem
                                                ? Positioned(
                                                    top: 20,
                                                    right: 6,
                                                    child: Center(
                                                      child: Icon(
                                                        Icons.check,
                                                        color: Colors.blue,
                                                        size: 30,
                                                      ),
                                                    ),
                                                  )
                                                : Container(),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 18.0),
                                              child: Container(
                                                // height: 120,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(8.0),
                                                  ),
                                                  // color: Colors.[100],
                                                  border: Border.all(
                                                    // color: Colors.blue,
                                                    color: ColorUtils.fromString(
                                                        homeController
                                                            .getFilteredItem[
                                                                index]
                                                            .styles[1]
                                                            .value
                                                            .toString()),
                                                    width: 3,
                                                  ),
                                                ),
                                                padding:
                                                    const EdgeInsets.all(15),
                                                child: Center(
                                                  child: Text(homeController
                                                      .getFilteredItem[index]
                                                      .name
                                                      .toString()),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                            },
                            primary: false,
                            // padding: const EdgeInsets.all(5),
                            padding: EdgeInsets.zero,
                            // gridDelegate:
                            //     SliverGridDelegateWithFixedCrossAxisCount(
                            //         crossAxisCount: 2),

                            gridDelegate: Get.width > 450
                                ? SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 12,
                                    mainAxisSpacing: 0.0,
                                    crossAxisSpacing: 0.0,
                                  )
                                : SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 0.0,
                                    crossAxisSpacing: 0.0,
                                  ),
                          ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
