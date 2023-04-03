// //flutter
// import 'package:customer_app/views/Login/login_screen.dart';
// import 'package:customer_app/widget/shadow_button.dart';
// import 'package:dots_indicator/dots_indicator.dart';
// import 'package:customer_app/controllers/introductionController.dart';
// import 'package:flutter/material.dart';
// //controllers
// import 'package:customer_app/controllers/splashController.dart';
// //models
// import 'package:customer_app/widget/baseRoute.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// //packages
// import 'package:get/get.dart';

// import '../BusinessLoan/more_basic_detail_entry_blscreen.dart';
// import '../CreaditCard/address_selection_screen3.dart';
// import '../CreaditCard/creadit_card_basic_detail_entryscreen.dart';
// import '../HomeLoan/basic_detail_entry_hlscreen6.dart';
// import '../Instant Loan/instant_loan_basic_detail_entry_ilscreen3.dart';
// import '../Instant Loan/more_basic_detail_entry_ilscreen.dart';
// import '../LoanAgainstProperty/basic_detail_entry_lapscreen6.dart';
// import '../bottom_navigation_screen.dart';
// import '../PersonalLoan/more_basic_detail_entry_plscreen.dart';

// ignore: must_be_immutable
// import 'package:get/get_core/src/get_main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:staffin/app/modules/login/login_view.dart';
// import 'package:staffin/app/modules/splash/splash_controller.dart';
// import 'package:staffin/app/routes/app_pages.dart';

import '../../routes/app_pages.dart';
import '../baseroute/BaseRoute.dart';
import 'introduction_controller.dart';
import '../shadow_button.dart';

// class IntroductionScreen1 extends BaseRoute {
//   //a - analytics
//   //o - observer
//   // IntroductionScreen1({a, o});

//   // IntroductionScreen1({Key? key});

//   final SplashController customerController = Get.put(SplashController());
//   final IntroductionController introductionController =
//       Get.put(IntroductionController());
//   late int selectedPage;
//   // PageController _pageController = selectedPage;
//   PageController _pageController = PageController();

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         // bool? result = await _onBackPressed();
//         // return exitAppDialog();
//         return true;
//       },
//       child: Scaffold(
//           backgroundColor: Colors.white,
//           body: GetBuilder<IntroductionController>(builder: (controller) {
//             return PageView.builder(
//                 itemCount: _imageUrl.length,
//                 controller: _pageController,
//                 onPageChanged: (index) {
//                   introductionController.setCurrentIndex(index);
//                   print(MediaQuery.of(context).size.height);
//                   print(MediaQuery.of(context).size.width);
//                 },
//                 itemBuilder: (BuildContext context, int index) {
//                   return Stack(
//                     children: [
//                       Container(
//                         // color: Colors.red,
//                         margin: EdgeInsets.only(top: 35, left: 15, right: 15),
//                         width: Get.width,
//                         height: MediaQuery.of(context).size.height * 0.51,
//                         child:
//                             //   SvgPicture.asset('assets/Savings-pana.svg',
//                             // )
//                             Image.asset(
//                           _imageUrl[index],
//                           fit: BoxFit.contain,
//                         ),
//                       ),
//                       Align(
//                         alignment: Alignment.bottomCenter,
//                         child: BottomSheet(
//                             enableDrag: false,
//                             onClosing: () {},
//                             builder: (BuildContext context) {
//                               return Container(
//                                 // margin: EdgeInsets.only(top: 10),

//                                 decoration: BoxDecoration(
//                                     color: Theme.of(context).primaryColor,
//                                     borderRadius: BorderRadius.only(
//                                         topLeft: Radius.circular(30),
//                                         topRight: Radius.circular(30))),
//                                 height:
//                                     MediaQuery.of(context).size.height * 0.4,
//                                 width: MediaQuery.of(context).size.width,
//                                 // height: 367,
//                                 // width: 385,
//                                 child: Column(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceEvenly,
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(
//                                           top: 10, right: 20, left: 20),
//                                       child: Text(
//                                         _titles[index],
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .headline2,
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding: const EdgeInsets.only(
//                                           top: 10, left: 20, right: 20),
//                                       child: Text(
//                                         _subtitles[index],
//                                         textAlign: TextAlign.center,
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyText2,
//                                       ),
//                                     ),
//                                     _textButtonLetStart(),
//                                     Padding(
//                                       padding: EdgeInsets.only(bottom: 0),
//                                       child: Align(
//                                         alignment: Alignment.bottomCenter,
//                                         child: DotsIndicator(
//                                           dotsCount: _titles.length,
//                                           position: introductionController
//                                               .currentIndex
//                                               .toDouble(),
//                                           onTap: (i) {
//                                             index = i.toInt();
//                                             _pageController.animateToPage(index,
//                                                 duration:
//                                                     Duration(microseconds: 1),
//                                                 curve: Curves.easeInOut);
//                                           },
//                                           decorator: DotsDecorator(
//                                             activeSize: const Size(30, 10),
//                                             size: const Size(17, 10),
//                                             activeColor: Colors.white,
//                                             color:
//                                                 Colors.white.withOpacity(0.5),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }),
//                       ),
//                     ],
//                   );

//                   // Stack(children: [
//                   //         title: 'Welcome To RupiLoan',
//                   //         body: 'Join the team of Digital Financial Advisors',
//                   //       ),
//                   //       PageViewModel(
//                   //           decoration: PageDecoration(
//                   //             // titleTextStyle: Theme.of(context).primaryTextTheme.headline5,
//                   //             descriptionPadding: EdgeInsets.only(left: 28, right: 28),
//                   //             titlePadding: EdgeInsets.only(
//                   //                 top: 15, bottom: 10, right: 35, left: 35),
//                   //             contentMargin: EdgeInsets.only(bottom: 35),
//                   //             imageFlex: 2,
//                   //             // bodyTextStyle: Theme.of(context).primaryTextTheme.caption
//                   //           ),
//                   //           image: Container(
//                   //             width: MediaQuery.of(context).size.width,
//                   //             child: Image.asset(
//                   //               'assets/Intro_GoDigital.png',
//                   //               fit: BoxFit.cover,
//                   //             ),
//                   //           ),
//                   //           title: 'Go Digital',
//                   //           body:
//                   //               'Submit loan application of your customer digitally.Also track loan status on your app'),
//                   //       PageViewModel(
//                   //           decoration: PageDecoration(
//                   //             // titleTextStyle: Theme.of(context).primaryTextTheme.headline5,
//                   //             descriptionPadding: EdgeInsets.only(left: 28, right: 28),
//                   //             titlePadding: EdgeInsets.only(
//                   //                 top: 15, bottom: 10, right: 35, left: 35),
//                   //             contentMargin: EdgeInsets.only(bottom: 35),
//                   //             imageFlex: 2,
//                   //             // bodyTextStyle: Theme.of(context).primaryTextTheme.caption
//                   //           ),
//                   //           image: Container(
//                   //             width: MediaQuery.of(context).size.width,
//                   //             child: Image.asset(
//                   //               'assets/Intro_Leads.png',
//                   //               fit: BoxFit.cover,
//                   //             ),
//                   //           ),
//                   //           title: 'Earn on Leads',
//                   //           body: 'Earn commissions even for just lead submission'),
//                   //       PageViewModel(
//                   //           decoration: PageDecoration(
//                   //             // titleTextStyle: Theme.of(context).primaryTextTheme.headline5,
//                   //             descriptionPadding: EdgeInsets.only(left: 28, right: 28),
//                   //             titlePadding: EdgeInsets.only(
//                   //                 top: 15, bottom: 15, right: 35, left: 35),
//                   //             contentMargin: EdgeInsets.only(bottom: 35),
//                   //             imageFlex: 2,
//                   //             // bodyTextStyle: Theme.of(context).primaryTextTheme.caption
//                   //           ),
//                   //           image: Container(
//                   //             width: MediaQuery.of(context).size.width,
//                   //             child: Image.asset(
//                   //               'assets/Intro_Traning.png',
//                   //               fit: BoxFit.cover,
//                   //             ),
//                   //           ),
//                   //           title: 'Training',
//                   //           body:
//                   //               'Learn, Revise and Refer to the largest pool of tutorials'),
//                   //     ],
//                   //   ),
//                   //   introductionController.selectedPage == 0 ||
//                   //           introductionController.selectedPage == 1 ||
//                   //           introductionController.selectedPage == 2
//                   //       ? Positioned(
//                   //           right: 15,
//                   //           top: 50,
//                   //           child: GestureDetector(
//                   //             onTap: () {
//                   //               Get.to(() => LoginScreen(), routeName: "Login");
//                   //             },
//                   //             child: Text(
//                   //               'Skip',
//                   //             ),
//                   //           ))
//                   //       : SizedBox(),
//                   //   introductionController.selectedPage == 3
//                   //       ? Positioned(
//                   //           bottom: 0,
//                   //           child: Container(
//                   //               margin: EdgeInsets.only(bottom: 10),
//                   //               height: 45,
//                   //               padding: EdgeInsets.only(left: 10, right: 10),
//                   //               width: MediaQuery.of(context).size.width,
//                   //               child: _textButtonLetStart()
//                   //               //  TextButton(
//                   //               //   onPressed: () {
//                   //               //     Get.to(() => LoginScreen(), routeName: "Login");
//                   //               //   },
//                   //               //   child: Text(
//                   //               //     "Let's Start!",
//                   //               //   ),
//                   //               // ),
//                   //               ),
//                   //         )
//                   //       : SizedBox()
//                   // ]);
//                 });
//           })),
//     );
//   }

//   List<String> _titles = [
//     'Welcome To Staffin',
//     'Go Digital',
//     'Choose The Perfection'
//   ];
//   List<String> _subtitles = [
//     'At Rupi Loan,we provide you with complete assistance to make personal finance decisions easy',
//     'Our experts across different states can help you decide the most-suited financial products',
//     'We ensure complete transparency and help you make complex decisions simple for you'
//   ];

//   List<String> _imageUrl = [
//     'assets/images/intro_bg1.png',
//     'assets/images/intro_bg2.png',
//     'assets/images/intro_bg3.png',
//   ];

//   //Textbutton Let's start
//   Widget _textButtonLetStart() {
//     return Container(
//       margin: EdgeInsets.only(left: 10, right: 10),
//       child: ShadowButton(
//         key: key,
//         text: "Get Started",
//         voidCallback: () async {
//           Get.to(() => LoginView());
//         },
//       ),
//     );
//   }
// }

class IntroductionScreen1 extends BaseRoute {
  final IntroductionController introductionController =
      Get.put(IntroductionController());

  // IntroductionScreen1({key: super.key});
  IntroductionScreen1({Key? key});

  //Textbutton Let's start
  // Widget _textButtonLetStart() {
  //   return Container(
  //     margin: EdgeInsets.only(left: 10, right: 10),
  //     child: ShadowButton(
  //       key: key,
  //       text: "Get Started",
  //       voidCallback: () async {
  //         Get.to(() => LoginView());
  //       },
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    // int index = 0;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          if (introductionController.currentIndex >= 2) {
            Get.offNamed(Routes.LOGIN);
            return;
          }
          introductionController.incrementCurrentIndex();
        },
        child: Text(
          ">",
          style: TextStyle(fontSize: 40, color: Colors.black),
        ),
      ),
      body: GetBuilder<IntroductionController>(
        builder: (controller) {
          return Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(introductionController
                        .getImageUrls[introductionController.currentIndex]),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 50, left: 15, bottom: 95),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      introductionController
                          .getTitles[introductionController.currentIndex],
                      style: TextStyle(
                        fontSize: 28,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "Simple Learning App",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.red.shade600,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      introductionController
                          .getSubTitles[introductionController.currentIndex],
                      style: TextStyle(
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
