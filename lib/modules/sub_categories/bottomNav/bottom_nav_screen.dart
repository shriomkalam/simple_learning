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
// import 'package:simple_learning/modules/sub_categories/sub_categories_binding.dart';
// import 'package:simple_learning/modules/sub_categories/sub_categories_view.dart';

// import '../../routes/app_pages.dart';
// import '../../utils/dimensions.dart';
// import '../../utils/images.dart';
// import '../schedule/schedule_view.dart';
import '../../../utils/dimensions.dart';
import '../../schedule/schedule_view.dart';
import '../create_prompt/create_prompt_view.dart';
import '../create_sub_categories/sub_categories_view.dart';
import 'bottom_nav_controller.dart';

class SubCategoriesBottomNavScreen extends StatefulWidget {
  final int pageIndex;
  SubCategoriesBottomNavScreen({required this.pageIndex});

  @override
  State<SubCategoriesBottomNavScreen> createState() =>
      _SubCategoriesBottomNavScreenState();
}

class _SubCategoriesBottomNavScreenState
    extends State<SubCategoriesBottomNavScreen> {
  var bottomBar = Get.put(() => SubCategoriesBottomNavController());
  final int _pageIndex = 0;

  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
  bool _canExit = GetPlatform.isWeb ? true : false;

  var dialogeController = Get.put(DialogController());

  @override
  Widget build(BuildContext context) {
    Get.put(SubCategoriesBottomNavController());
    // bool _isUserLoggedIn = Get.find<AuthController>().isLoggedIn();
    return WillPopScope(
      onWillPop: () async {
        // if (_pageIndex != 0) {
        //   Get.find<SubCategoriesBottomNavController>().changePage(BnbItem.home);
        //   return false;
        // } else {
        //   if (_canExit) {
        //     return true;
        //   } else {
        //     Fluttertoast.showToast(
        //         msg: 'back_press_again_to_exit',
        //         toastLength: Toast.LENGTH_SHORT,
        //         gravity: ToastGravity.BOTTOM,
        //         timeInSecForIosWeb: 1,
        //         backgroundColor: Colors.green,
        //         textColor: Colors.white,
        //         fontSize: 16.0);
        //     _canExit = true;
        //     Timer(Duration(seconds: 2), () {
        //       _canExit = false;
        //     });
        //     return false;
        //   }
        // }
        Get.back();
        return false;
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
                  InkWell(
                    onTap: () {
                      Get.find<SubCategoriesBottomNavController>()
                          .changePage(BnbItem.createSubCat);
                    },
                    child: SizedBox(
                      width: Get.width / 6.2,
                      child: Column(
                        children: [
                          Icon(
                            Icons.playlist_add,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 13.0),
                              child: Text(
                                " Create Sub Categories",
                                style: TextStyle(
                                  fontSize: 8,
                                  // fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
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
                      // Get.put(() => SubCategoriesBinding());
                      // Get.to(SubCategoriesView());
                      Get.find<SubCategoriesBottomNavController>()
                          .changePage(BnbItem.createFlow);
                    },
                    child: SizedBox(
                      width: Get.width / 6.2,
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
                              "Create \n Flow",
                              style: TextStyle(
                                fontSize: 8,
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
                  //     width: Get.width / 6.2,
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
                  //               fontSize: 8,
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
                      // Get.defaultDialog(
                      //   title: "Create Dialogue",
                      //   // middleText: "to pick image",
                      //   // textCancel: "Camera",
                      //   // onCancel: () => pickImage(ImageSource.camera),
                      //   // textConfirm: "Gallery",
                      //   // onConfirm: () => pickImage(ImageSource.gallery),
                      //   content: ListView(
                      //     shrinkWrap: true,
                      //     children: [
                      //       SizedBox(
                      //         height: 50,
                      //         child: TextField(
                      //           // controller: employeeController.empFinder,
                      //           onChanged: (value) {
                      //             // employeeController.filterEmp(value);
                      //             // controller.filterItemList(value);
                      //           },
                      //           // autofocus: true,
                      //           style: TextStyle(
                      //               color: Colors.grey.shade900, fontSize: 20),
                      //           decoration: InputDecoration(
                      //             filled: true,
                      //             fillColor: Colors.grey.withOpacity(.2),
                      //             enabledBorder: OutlineInputBorder(
                      //               borderSide: BorderSide(
                      //                 color: Colors.grey.shade100,
                      //               ),
                      //               borderRadius: BorderRadius.circular(10),
                      //             ),
                      //             border: OutlineInputBorder(
                      //               borderRadius: BorderRadius.circular(10),
                      //               borderSide:
                      //                   BorderSide(color: Colors.grey.shade100),
                      //             ),
                      //             // prefixIcon: const Icon(Icons.search),
                      //             // suffixIcon: Icon(Icons.visibility_off),
                      //             hintText: 'Text ',
                      //             hintStyle: const TextStyle(
                      //                 color: Colors.grey, fontSize: 15),
                      //           ),
                      //         ),
                      //       ),
                      //       SizedBox(
                      //         height: 2,
                      //       ),
                      //       Align(
                      //         alignment: Alignment.centerRight,
                      //         child: InkWell(
                      //           onTap: () {
                      //             Get.defaultDialog(
                      //               title: 'Pick a color!',
                      //               content: SingleChildScrollView(
                      //                 child: ColorPicker(
                      //                   pickerColor:
                      //                       dialogeController.getPickerColor,
                      //                   onColorChanged:
                      //                       dialogeController.changeColor,
                      //                 ),
                      //                 // Use Material color picker:
                      //                 //
                      //                 // child: MaterialPicker(
                      //                 //   pickerColor: pickerColor,
                      //                 //   onColorChanged: changeColor,
                      //                 //   showLabel: true, // only on portrait mode
                      //                 // ),
                      //                 //
                      //                 // Use Block color picker:
                      //                 //
                      //                 // child: BlockPicker(
                      //                 //   pickerColor: currentColor,
                      //                 //   onColorChanged: changeColor,
                      //                 // ),
                      //                 //
                      //                 // child: MultipleChoiceBlockPicker(
                      //                 //   pickerColors: currentColors,
                      //                 //   onColorsChanged: changeColors,
                      //                 // ),
                      //               ),
                      //               actions: [
                      //                 TextButton(
                      //                   onPressed: () => Get.back(),
                      //                   child: Text('Cancel'),
                      //                 ),
                      //                 ElevatedButton(
                      //                   // onPressed: () => Get.back(result: selectedColor),
                      //                   onPressed: () {
                      //                     dialogeController.updateCurrentColor(
                      //                         dialogeController.getPickerColor);
                      //                     Get.back();
                      //                     // global.showSnackBar(

                      //                     //   "You Picked",
                      //                     //   "${dialogeController.getCurrentColor}",
                      //                     //   duration: Duration(seconds: 3),
                      //                     // );

                      //                     Get.snackbar(
                      //                         "You Picked",
                      //                         backgroundColor: dialogeController
                      //                             .getCurrentColor,
                      //                         "This Color",
                      //                         dismissDirection:
                      //                             DismissDirection.horizontal,
                      //                         showProgressIndicator: false,
                      //                         isDismissible: true,
                      //                         duration: Duration(seconds: 2),
                      //                         snackPosition:
                      //                             SnackPosition.BOTTOM);
                      //                   },
                      //                   // },
                      //                   child: Text('OK'),
                      //                 ),
                      //               ],
                      //             );
                      //           },
                      //           child: Text("Pick Color"),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      //   backgroundColor: Colors.white,
                      //   titleStyle: TextStyle(color: Colors.grey),
                      //   middleTextStyle: TextStyle(color: Colors.grey),
                      //   actions: [
                      //     TextButton(
                      //       onPressed: () => Get.back(),
                      //       child: Text('Cancel'),
                      //     ),
                      //     ElevatedButton(
                      //       // onPressed: () => Get.back(result: selectedColor),
                      //       onPressed: () {
                      //         dialogeController.updateCurrentColor(
                      //             dialogeController.getPickerColor);
                      //         Get.back();
                      //         // global.showSnackBar(

                      //         //   "You Picked",
                      //         //   "${dialogeController.getCurrentColor}",
                      //         //   duration: Duration(seconds: 3),
                      //         // );

                      //         Get.snackbar(
                      //             "You Picked",
                      //             backgroundColor:
                      //                 dialogeController.getCurrentColor,
                      //             "This Color",
                      //             dismissDirection: DismissDirection.horizontal,
                      //             showProgressIndicator: false,
                      //             isDismissible: true,
                      //             duration: Duration(seconds: 2),
                      //             snackPosition: SnackPosition.BOTTOM);
                      //       },
                      //       // },
                      //       child: Text('OK'),
                      //     ),
                      //   ],
                      // );
                      Get.find<SubCategoriesBottomNavController>()
                          .changePage(BnbItem.changeCategory);
                    },
                    child: SizedBox(
                      width: Get.width / 6.2,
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
                              "  Change \nCategory",
                              style: TextStyle(
                                fontSize: 8,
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
                      Get.find<SubCategoriesBottomNavController>()
                          .changePage(BnbItem.createRelationship);
                    },
                    child: SizedBox(
                      width: Get.width / 6.2,
                      child: Column(
                        children: [
                          Icon(
                            Icons.person,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "     Create \nRelationship",
                              style: TextStyle(
                                fontSize: 8,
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
                      Get.find<SubCategoriesBottomNavController>()
                          .changePage(BnbItem.createPrompt);
                    },
                    child: SizedBox(
                      width: Get.width / 6.2,
                      child: Column(
                        children: [
                          Icon(
                            Icons.terminal,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              " Create\nPrompt",
                              style: TextStyle(
                                fontSize: 8,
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
                      Get.find<SubCategoriesBottomNavController>()
                          .changePage(BnbItem.more);
                    },
                    child: SizedBox(
                      width: Get.width / 6.2,
                      child: Column(
                        children: [
                          Icon(
                            Icons.more_vert,
                            size: 35,
                            color: Colors.white,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "More..",
                              style: TextStyle(
                                fontSize: 8,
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

  // Widget _bnbItem(
  //     {required String icon,
  //     required BnbItem bnbItem,
  //     required GestureTapCallback onTap,
  //     context}) {
  //   return Obx(() => Expanded(
  //           child: InkWell(
  //         onTap: onTap,
  //         child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
  //           icon.isEmpty
  //               ? SizedBox(width: 20, height: 20)
  //               : Image.asset(
  //                   icon,
  //                   width: 18,
  //                   height: 18,
  //                   color: Get.find<SubCategoriesBottomNavController>()
  //                               .currentPage
  //                               .value ==
  //                           bnbItem
  //                       ? Colors.white
  //                       : Theme.of(context).secondaryHeaderColor,
  //                 ),
  //           SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
  //           Text(
  //             bnbItem.name.toString(),
  //           ),
  //         ]),
  //       )));
  // }

  _bottomNavigationView() {
    // PriceConverter.getCurrency();
    switch (Get.find<SubCategoriesBottomNavController>().currentPage.value) {
      case BnbItem.createSubCat:
        return SubCategoriesView();
      case BnbItem.createFlow:
        // if (!Get.find<AuthController>().isLoggedIn()) {
        //   break;
        // } else {
        return ScheduleView();
      // }
      case BnbItem.changeCategory:
        // if (!Get.find<AuthController>().isLoggedIn()) {
        //   break;
        // } else {
        // return Get.toNamed(Routes.getCartRoute());

        return ScheduleView();
      // }
      case BnbItem.createRelationship:
        return ScheduleView();
      case BnbItem.createPrompt:
        return CreatePromptView();
      //no page will will be return shows only menu dialog from _bnbItem tap
      case BnbItem.more:
        return ScheduleView();
        break;
    }
  }
}
