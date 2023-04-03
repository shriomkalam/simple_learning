import 'dart:async';
// import 'package:demandium/components/cart_widget.dart';
// import 'package:demandium/core/helper/price_converter.dart';
// import 'package:demandium/core/helper/responsive_helper.dart';
// import 'package:demandium/core/helper/route_helper.dart';
// import 'package:demandium/feature/auth/controller/auth_controller.dart';
// import 'package:demandium/feature/bottomNav/controller/bottom_nav_controller.dart';
// import 'package:demandium/feature/home/home_screen.dart';
// import 'package:demandium/feature/menu/menu_screen.dart';
// import 'package:demandium/feature/offers/offer_screen.dart';
// import 'package:demandium/feature/service_booking/view/booking_screen.dart';
// import 'package:demandium/utils/dimensions.dart';
// import 'package:demandium/utils/images.dart';
// import 'package:demandium/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:simple_learning/global.dart' as global;
import 'package:simple_learning/models/createDialogueController.dart';
import 'package:simple_learning/modules/home/home_view.dart';
import 'package:simple_learning/modules/sub_categories/bottomNav/bottom_nav_screen.dart';
// import 'package:simple_learning/modules/sub_categories/sub_categories_binding.dart';
// import 'package:simple_learning/modules/sub_categories/sub_categories_view.dart';

import '../../routes/app_pages.dart';
import '../../utils/dimensions.dart';
import '../../utils/images.dart';
import '../schedule/schedule_view.dart';
import '../sub_categories/bottomNav/bottom_nav_binding.dart';
import '../sub_categories/create_sub_categories/sub_categories_binding.dart';
import 'bottom_nav_controller.dart';

class BottomNavScreen extends StatefulWidget {
  final int pageIndex;
  BottomNavScreen({required this.pageIndex});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  var bottomBar = Get.put(() => BottomNavController());
  final int _pageIndex = 0;

  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
  bool _canExit = GetPlatform.isWeb ? true : false;

  var dialogeController = Get.put(DialogController());

  @override
  Widget build(BuildContext context) {
    Get.put(BottomNavController());
    // bool _isUserLoggedIn = Get.find<AuthController>().isLoggedIn();
    return WillPopScope(
      onWillPop: () async {
        if (_pageIndex != 0) {
          Get.find<BottomNavController>().changePage(BnbItem.home);
          return false;
        } else {
          if (_canExit) {
            return true;
          } else {
            Fluttertoast.showToast(
                msg: 'back_press_again_to_exit',
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.green,
                textColor: Colors.white,
                fontSize: 16.0);
            _canExit = true;
            Timer(Duration(seconds: 2), () {
              _canExit = false;
            });
            return false;
          }
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        // floatingActionButton:
        //     // ResponsiveHelper.isDesktop(context)
        //     //     ? null
        //     //     :
        //     InkWell(
        //   // onTap: () => Get.toNamed(RouteHelper.getCartRoute()),
        //   child: Container(
        //       height: 70,
        //       width: 70,
        //       alignment: Alignment.center,
        //       decoration: BoxDecoration(
        //         color: _pageIndex == 2
        //             ? null
        //             : Get.isDarkMode
        //                 ? Theme.of(context).colorScheme.primary
        //                 : Theme.of(context).colorScheme.secondary,
        //         shape: BoxShape.circle,
        //         gradient: _pageIndex == 2
        //             ? LinearGradient(
        //                 colors: [Color(0xFFFBBB00), Color(0xFFFF833D)],
        //                 begin: Alignment.topCenter,
        //                 end: Alignment.bottomCenter,
        //               )
        //             : null,
        //       ),
        //       child:
        //           // CartWidget(
        //           //     color: Get.isDarkMode
        //           //         ? Theme.of(context).primaryColorLight
        //           //         : Colors.white,
        //           //     size: 30),
        //           Center(child: Text("Cart"))),
        // ),
        // floatingActionButtonLocation:
        //     FloatingActionButtonLocation.miniCenterDocked,
        bottomNavigationBar: SafeArea(
          child: Container(
            width: Get.width,
            height: 70,
            alignment: Alignment.center,
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_EXTRA_SMALL),
            color: Get.isDarkMode
                ? Theme.of(context).cardColor.withOpacity(.5)
                // : Theme.of(context).primaryColor,
                : Colors.red.shade900,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Obx(() => Expanded(
                  //         child: InkWell(
                  //       onTap: () {
                  //         Get.find<BottomNavController>().changePage(BnbItem.home);
                  //       },
                  //       child: Column(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           children: [
                  //             Images.home.isEmpty
                  //                 ? SizedBox(width: 20, height: 20)
                  //                 : Image.asset(
                  //                     Images.home,
                  //                     width: 18,
                  //                     height: 18,
                  //                     color: Get.find<BottomNavController>()
                  //                                 .currentPage
                  //                                 .value ==
                  //                             BnbItem.home
                  //                         ? Colors.white
                  //                         : Theme.of(context).secondaryHeaderColor,
                  //                   ),
                  //             SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                  //             Text(
                  //               BnbItem.home != BnbItem.cart
                  //                   ? BnbItem.home.name.toString()
                  //                   : '',
                  //             ),
                  //           ]),
                  //     )))
                  // SizedBox(
                  //   width: 3,
                  // ),
                  InkWell(
                    onTap: () {
                      Get.find<BottomNavController>().changePage(BnbItem.home);
                    },
                    child: SizedBox(
                      width: Get.width / 5.4,
                      child: Column(
                        children: [
                          Icon(
                            Icons.home,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Home\nScreen",
                              style: TextStyle(
                                fontSize: 10,
                                // fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Get.find<BottomNavController>()
                      //     .changePage(BnbItem.bookings);
                      // Get.toNamed(Routes.SUBCATEGORIES);
                      Get.put(() => SubCategoriesBinding());
                      Get.put(() => SubCategoriesBottomNavBinding());
                      // Get.to(SubCategoriesView());
                      Get.to(() => SubCategoriesBottomNavScreen(pageIndex: 0));
                    },
                    child: SizedBox(
                      width: Get.width / 5.4,
                      child: Column(
                        children: [
                          Icon(
                            Icons.menu_open,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "       Create \nSubCategories",
                              style: TextStyle(
                                fontSize: 10,
                                // fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  // // Dialoge with color and text in one
                  // InkWell(
                  //   onTap: () {
                  //     // Get.find<BottomNavController>().changePage(BnbItem.home);
                  //     Get.defaultDialog(
                  //       title: "Pick an Color",
                  //       middleText: "to pick image",
                  //       // textCancel: "Camera",
                  //       // onCancel: () => pickImage(ImageSource.camera),
                  //       // textConfirm: "Gallery",
                  //       // onConfirm: () => pickImage(ImageSource.gallery),
                  //       content: ListView(
                  //         shrinkWrap: true,
                  //         children: [
                  //           SizedBox(
                  //             height: 45,
                  //             child: TextField(
                  //               // controller: employeeController.empFinder,
                  //               onChanged: (value) {
                  //                 // employeeController.filterEmp(value);
                  //                 // controller.filterItemList(value);
                  //               },
                  //               // autofocus: true,
                  //               style: TextStyle(
                  //                   color: Colors.grey.shade900, fontSize: 20),
                  //               decoration: InputDecoration(
                  //                 filled: true,
                  //                 fillColor: Colors.grey.withOpacity(.2),
                  //                 enabledBorder: OutlineInputBorder(
                  //                   borderSide: BorderSide(
                  //                     color: Colors.grey.shade100,
                  //                   ),
                  //                   borderRadius: BorderRadius.circular(10),
                  //                 ),
                  //                 border: OutlineInputBorder(
                  //                   borderRadius: BorderRadius.circular(10),
                  //                   borderSide:
                  //                       BorderSide(color: Colors.grey.shade100),
                  //                 ),
                  //                 // prefixIcon: const Icon(Icons.search),
                  //                 // suffixIcon: Icon(Icons.visibility_off),
                  //                 hintText: 'Text ',
                  //                 hintStyle: const TextStyle(
                  //                     color: Colors.grey, fontSize: 15),
                  //               ),
                  //             ),
                  //           ),
                  //           SizedBox(
                  //             height: 2,
                  //           ),
                  //           ColorPicker(
                  //             pickerColor: dialogeController.getPickerColor,
                  //             onColorChanged: dialogeController.changeColor,
                  //           ),
                  //         ],
                  //       ),
                  //       backgroundColor: Colors.white,
                  //       titleStyle: TextStyle(color: Colors.grey),
                  //       middleTextStyle: TextStyle(color: Colors.grey),
                  //       actions: [
                  //         TextButton(
                  //           onPressed: () => Get.back(),
                  //           child: Text('Cancel'),
                  //         ),
                  //         ElevatedButton(
                  //           // onPressed: () => Get.back(result: selectedColor),
                  //           onPressed: () {
                  //             dialogeController.updateCurrentColor(
                  //                 dialogeController.getPickerColor);
                  //             Get.back();
                  //             // global.showSnackBar(

                  //             //   "You Picked",
                  //             //   "${dialogeController.getCurrentColor}",
                  //             //   duration: Duration(seconds: 3),
                  //             // );

                  //             Get.snackbar(
                  //                 "You Picked",
                  //                 backgroundColor:
                  //                     dialogeController.getCurrentColor,
                  //                 "This Color",
                  //                 dismissDirection: DismissDirection.horizontal,
                  //                 showProgressIndicator: false,
                  //                 isDismissible: true,
                  //                 duration: Duration(seconds: 2),
                  //                 snackPosition: SnackPosition.BOTTOM);
                  //           },
                  //           // },
                  //           child: Text('OK'),
                  //         ),
                  //       ],
                  //     );
                  //   },
                  //   child: SizedBox(
                  //     width: Get.width / 5.4,
                  //     child: Column(
                  //       children: [
                  //         Icon(
                  //           Icons.comment,
                  //           size: 35,
                  //           color: Colors.white,
                  //         ),
                  //         Align(
                  //           alignment: Alignment.center,
                  //           child: Text(
                  //             "   Create \nDialogues",
                  //             style: TextStyle(
                  //               fontSize: 10,
                  //               // fontWeight: FontWeight.bold,
                  //               color: Colors.white,
                  //             ),
                  //           ),
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  // ),

                  InkWell(
                    onTap: () {
                      // Get.find<BottomNavController>().changePage(BnbItem.home);
                      Get.defaultDialog(
                        title: "Create Dialogue",
                        // middleText: "to pick image",
                        // textCancel: "Camera",
                        // onCancel: () => pickImage(ImageSource.camera),
                        // textConfirm: "Gallery",
                        // onConfirm: () => pickImage(ImageSource.gallery),
                        content: ListView(
                          shrinkWrap: true,
                          children: [
                            SizedBox(
                              height: 50,
                              child: TextField(
                                // controller: employeeController.empFinder,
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
                                  GetBuilder<DialogController>(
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
                                            pickerColor: dialogeController
                                                .getPickerColor,
                                            onColorChanged:
                                                dialogeController.changeColor,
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
                                            onPressed: () => Get.back(),
                                            child: Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            // onPressed: () => Get.back(result: selectedColor),
                                            onPressed: () {
                                              dialogeController
                                                  .updateCurrentColor(
                                                      dialogeController
                                                          .getPickerColor);
                                              Get.back();
                                              // global.showSnackBar(

                                              //   "You Picked",
                                              //   "${dialogeController.getCurrentColor}",
                                              //   duration: Duration(seconds: 3),
                                              // );

                                              Get.snackbar(
                                                  "You Picked",
                                                  backgroundColor:
                                                      dialogeController
                                                          .getCurrentColor,
                                                  "This Color",
                                                  dismissDirection:
                                                      DismissDirection
                                                          .horizontal,
                                                  showProgressIndicator: false,
                                                  isDismissible: true,
                                                  duration:
                                                      Duration(seconds: 2),
                                                  snackPosition:
                                                      SnackPosition.BOTTOM);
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
                              dialogeController.updateCurrentColor(
                                  dialogeController.getPickerColor);
                              Get.back();
                              // global.showSnackBar(

                              //   "You Picked",
                              //   "${dialogeController.getCurrentColor}",
                              //   duration: Duration(seconds: 3),
                              // );

                              Get.snackbar(
                                  "You Picked",
                                  backgroundColor:
                                      dialogeController.getCurrentColor,
                                  "This Color",
                                  dismissDirection: DismissDirection.horizontal,
                                  showProgressIndicator: false,
                                  isDismissible: true,
                                  duration: Duration(seconds: 2),
                                  snackPosition: SnackPosition.BOTTOM);
                            },
                            // },
                            child: Text('OK'),
                          ),
                        ],
                      );
                    },
                    child: SizedBox(
                      width: Get.width / 5.4,
                      child: Column(
                        children: [
                          Icon(
                            Icons.comment,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "   Create \nDialogues",
                              style: TextStyle(
                                fontSize: 10,
                                // fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Get.find<BottomNavController>()
                          .changePage(BnbItem.createFlow);
                    },
                    child: SizedBox(
                      width: Get.width / 5.4,
                      child: Column(
                        children: [
                          Icon(
                            Icons.add,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Create \n  Flow",
                              style: TextStyle(
                                fontSize: 10,
                                // fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.find<BottomNavController>()
                          .changePage(BnbItem.schedule);
                    },
                    child: SizedBox(
                      width: Get.width / 5.4,
                      child: Column(
                        children: [
                          Icon(
                            Icons.date_range,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Schedule",
                              style: TextStyle(
                                fontSize: 10,
                                // fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  // _bnbItem(
                  //     icon: Images.home,
                  //     bnbItem: BnbItem.home,
                  //     onTap: () {
                  //       Get.find<BottomNavController>().changePage(BnbItem.home);
                  //     },
                  //     context: context),
                  // _bnbItem(
                  //     icon: Images.bookings,
                  //     bnbItem: BnbItem.bookings,
                  //     onTap: () {
                  //       // if (!_isUserLoggedIn) {
                  //       // Get.toNamed(
                  //       //     RouteHelper.getNotLoggedScreen('my_bookings'.tr));
                  //       // } else {
                  //       Get.find<BottomNavController>()
                  //           .changePage(BnbItem.bookings);
                  //       // }
                  //     },
                  //     context: context),
                  // _bnbItem(
                  //     icon: '',
                  //     bnbItem: BnbItem.cart,
                  //     onTap: () {
                  //       // if (!_isUserLoggedIn) {
                  //       // Get.toNamed(
                  //       //     RouteHelper.getSignInRoute(RouteHelper.main));
                  //       // } else {
                  //       Get.find<BottomNavController>().changePage(BnbItem.cart);
                  //       // }
                  //     },
                  //     context: context),
                  // _bnbItem(
                  //     icon: Images.offerMenu,
                  //     bnbItem: BnbItem.offers,
                  //     onTap: () {
                  //       Get.find<BottomNavController>().changePage(BnbItem.offers);
                  //     },
                  //     context: context),
                  // _bnbItem(
                  //     icon: Images.menu,
                  //     bnbItem: BnbItem.more,
                  //     onTap: () {
                  //       Get.bottomSheet(ScheduleView(),
                  //           backgroundColor: Colors.transparent,
                  //           isScrollControlled: true);
                  //     },
                  //     context: context),
                ]),
          ),
        ),
        body: Obx(() => _bottomNavigationView()),
      ),
    );
  }

  Widget _bnbItem(
      {required String icon,
      required BnbItem bnbItem,
      required GestureTapCallback onTap,
      context}) {
    return Obx(() => Expanded(
            child: InkWell(
          onTap: onTap,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            icon.isEmpty
                ? SizedBox(width: 20, height: 20)
                : Image.asset(
                    icon,
                    width: 18,
                    height: 18,
                    color: Get.find<BottomNavController>().currentPage.value ==
                            bnbItem
                        ? Colors.white
                        : Theme.of(context).secondaryHeaderColor,
                  ),
            SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
            Text(
              bnbItem.name.toString(),
            ),
          ]),
        )));
  }

  _bottomNavigationView() {
    // PriceConverter.getCurrency();
    switch (Get.find<BottomNavController>().currentPage.value) {
      case BnbItem.home:
        return HomeView();
      case BnbItem.createCategories:
        // if (!Get.find<AuthController>().isLoggedIn()) {
        //   break;
        // } else {
        return ScheduleView();
      // }
      case BnbItem.createDialoge:
        // if (!Get.find<AuthController>().isLoggedIn()) {
        //   break;
        // } else {
        // return Get.toNamed(Routes.getCartRoute());

        return ScheduleView();
      // }
      case BnbItem.createFlow:
        return ScheduleView();
      //no page will will be return shows only menu dialog from _bnbItem tap
      case BnbItem.schedule:
        return ScheduleView();
        break;
    }
  }
}
