import 'dart:math';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:simple_learning/global.dart';
import '../../apiHelper.dart';
import '../../global.dart' as global;
// import 'package:staffin/app/modules/login/login_view.dart';
// import 'package:staffin/app/modules/signup/signup_controller.dart';

import '../../routes/app_pages.dart';
import '../baseroute/BaseRoute.dart';
import 'signup_controller.dart';

class SignUpView extends BaseRoute {
  // final GlobalKey<FormState> _formKey = GlobalKey();
  TextEditingController empId = TextEditingController();
  bool passwordVisible = false;

  final SignUpController signUpController = Get.put(SignUpController());

  SignUpView({Key? key});
  @override
  Widget build(BuildContext context) {
    // return GetBuilder<SignUpController>(builder: (controller) {
    //   return signUpController.isLoanLoaded
    //       ?
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/login_bg.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.only(top: 170.0),
          child: Container(
            child: ListView(
              physics: BouncingScrollPhysics(),
              children: [
                GetBuilder<SignUpController>(
                  builder: (controller) {
                    return signUpController.isLoanLoaded
                        ? Form(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            key: controller.loginFormKey,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 15.0, left: 15, right: 15),
                              child: Column(
                                children: [
                                  // SizedBox(
                                  //   height: 50,
                                  // ),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Create an Account",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Lorem lepsem is the dumy text of the printing",
                                      style: TextStyle(
                                        // fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  // Container(
                                  //   decoration: BoxDecoration(
                                  //     borderRadius: BorderRadius.only(
                                  //       topRight: Radius.circular(10.0),
                                  //       bottomRight: Radius.circular(10.0),
                                  //       topLeft: Radius.circular(10.0),
                                  //       bottomLeft: Radius.circular(10.0),
                                  //     ),
                                  //     // color: Colors.grey[100],
                                  //     border: Border.all(
                                  //       color: Colors.grey.shade100,
                                  //       width: 2,
                                  //     ),
                                  //   ),
                                  //   child: TextFormField(
                                  //     controller: empId,
                                  //     validator: (value) {
                                  //       if (value!.isEmpty ||
                                  //           !value.contains('@')) {
                                  //         return "Name Can't be empty!";
                                  //       }
                                  //     },
                                  //     // obscureText: passwordVisible,
                                  //     decoration: InputDecoration(
                                  //       border: InputBorder.none,
                                  //       hintText: "Name",
                                  //       labelText: "Name",
                                  //       alignLabelWithHint: false,
                                  //       filled: true,
                                  //     ),
                                  //     keyboardType:
                                  //         TextInputType.visiblePassword,
                                  //     textInputAction: TextInputAction.done,
                                  //   ),
                                  // ),

                                  // ---- name text field

                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 1.0, right: 1.0, top: 3),
                                    child: TextFormField(
                                      controller: controller.name,
                                      // autofocus: true,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please Enter Name';
                                        }
                                        return null;
                                      },
                                      keyboardType: TextInputType.text,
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
                                                  BorderRadius.circular(20)),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade100)),
                                          prefixIcon: Icon(Icons.person),
                                          // suffixIcon:
                                          //     Icon(Icons.visibility_off),
                                          hintText: 'David Smith',
                                          hintStyle: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 15)),
                                    ),
                                  ),

                                  SizedBox(
                                    height: 10,
                                  ),
                                  // Container(
                                  //   decoration: BoxDecoration(
                                  //     borderRadius: BorderRadius.only(
                                  //       topRight: Radius.circular(10.0),
                                  //       bottomRight: Radius.circular(10.0),
                                  //       topLeft: Radius.circular(10.0),
                                  //       bottomLeft: Radius.circular(10.0),
                                  //     ),
                                  //     // color: Colors.grey[100],
                                  //     border: Border.all(
                                  //       color: Colors.grey.shade100,
                                  //       width: 2,
                                  //     ),
                                  //   ),
                                  //   child: TextFormField(
                                  //     controller: empId,
                                  //     validator: (value) {
                                  //       if (value!.isEmpty ||
                                  //           !value.contains('@')) {
                                  //         return 'Invalid email!';
                                  //       }
                                  //     },
                                  //     // obscureText: passwordVisible,
                                  //     decoration: InputDecoration(
                                  //       border: InputBorder.none,
                                  //       hintText: "Employee Id..",
                                  //       labelText: "Employee Id",
                                  //       // helperText: "Employee Id ",
                                  //       // helperStyle:
                                  //       //     TextStyle(color: Colors.green),
                                  //       // suffixIcon: IconButton(
                                  //       //   icon: Icon(passwordVisible
                                  //       //       ? Icons.visibility
                                  //       //       : Icons.visibility_off),
                                  //       //   onPressed: () {
                                  //       //     //  setState(
                                  //       //     //    () {
                                  //       //     //      passwordVisible = !passwordVisible;
                                  //       //     //    },
                                  //       //     //  );
                                  //       //   },
                                  //       // ),
                                  //       alignLabelWithHint: false,
                                  //       filled: true,
                                  //     ),
                                  //     keyboardType:
                                  //         TextInputType.visiblePassword,
                                  //     textInputAction: TextInputAction.done,
                                  //   ),
                                  // ),

                                  // ---- mobile number text field

                                  // Padding(
                                  //   padding: const EdgeInsets.only(
                                  //       left: 1.0, right: 1.0, top: 3),
                                  //   child: TextFormField(
                                  //     // controller: controller.empFinder,
                                  //     // autofocus: true,
                                  //     validator: (value) {
                                  //       if (value!.isEmpty ||
                                  //           !value.contains('@')) {
                                  //         return 'Please Enter number';
                                  //       }
                                  //     },
                                  //     keyboardType: TextInputType.text,
                                  //     style: TextStyle(
                                  //         color: Colors.grey.shade900,
                                  //         fontSize: 20),
                                  //     decoration: InputDecoration(
                                  //         filled: true,
                                  //         fillColor:
                                  //             Colors.grey.withOpacity(.2),
                                  //         enabledBorder: OutlineInputBorder(
                                  //             borderSide: BorderSide(
                                  //               color: Colors.grey.shade100,
                                  //             ),
                                  //             borderRadius:
                                  //                 BorderRadius.circular(20)),
                                  //         border: OutlineInputBorder(
                                  //             borderRadius:
                                  //                 BorderRadius.circular(20),
                                  //             borderSide: BorderSide(
                                  //                 color: Colors.grey.shade100)),
                                  //         prefixIcon: Icon(Icons.call),
                                  //         // suffixIcon:
                                  //         //     Icon(Icons.visibility_off),
                                  //         hintText: '9988662200',
                                  //         hintStyle: TextStyle(
                                  //             color: Colors.grey,
                                  //             fontSize: 15)),
                                  //   ),
                                  // ),

                                  // SizedBox(
                                  //   height: 10,
                                  // ),

                                  // ---- email address text field
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 1.0, right: 1.0, top: 3),
                                    child: TextFormField(
                                      controller: controller.email,
                                      // autofocus: true,
                                      validator: (value) {
                                        if (!GetUtils.isEmail(value!)) {
                                          return 'Please Enter email address';
                                        }
                                        return null;
                                      },
                                      keyboardType: TextInputType.emailAddress,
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
                                                  BorderRadius.circular(20)),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade100)),
                                          prefixIcon: Icon(Icons.email),
                                          // suffixIcon:
                                          //     Icon(Icons.visibility_off),
                                          hintText: 'david@gmail.com',
                                          hintStyle: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 15)),
                                    ),
                                  ),

                                  SizedBox(
                                    height: 10,
                                  ),

                                  // Container(
                                  //   decoration: BoxDecoration(
                                  //     borderRadius: BorderRadius.only(
                                  //       topRight: Radius.circular(10.0),
                                  //       bottomRight: Radius.circular(10.0),
                                  //       topLeft: Radius.circular(10.0),
                                  //       bottomLeft: Radius.circular(10.0),
                                  //     ),
                                  //     // color: Colors.grey[100],
                                  //     border: Border.all(
                                  //       color: Colors.grey.shade100,
                                  //       width: 2,
                                  //     ),
                                  //   ),
                                  //   child: TextFormField(
                                  //     obscureText: passwordVisible,
                                  //     validator: (value) {
                                  //       if (value!.isEmpty ||
                                  //           !value.contains('@')) {
                                  //         return 'Invalid password!';
                                  //       }
                                  //     },
                                  //     decoration: InputDecoration(
                                  //       border: InputBorder.none,
                                  //       hintText: "Password",
                                  //       labelText: "Password",
                                  //       helperText:
                                  //           "Password must contain special character",
                                  //       helperStyle:
                                  //           TextStyle(color: Colors.green),
                                  //       suffixIcon: IconButton(
                                  //         icon: Icon(passwordVisible
                                  //             ? Icons.visibility
                                  //             : Icons.visibility_off),
                                  //         onPressed: () {
                                  //           //  setState(
                                  //           //    () {
                                  //           //      passwordVisible = !passwordVisible;
                                  //           //    },
                                  //           //  );
                                  //         },
                                  //       ),
                                  //       alignLabelWithHint: false,
                                  //       filled: true,
                                  //     ),
                                  //     keyboardType:
                                  //         TextInputType.visiblePassword,
                                  //     textInputAction: TextInputAction.done,
                                  //   ),
                                  // ),

                                  // ---- password text field

                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 1.0, right: 1.0, top: 3),
                                    child: TextFormField(
                                      controller: controller.password,
                                      obscureText: !controller.hidePass,
                                      // autofocus: true,
                                      validator: (value) {
                                        if (!GetUtils.isLengthBetween(
                                            value, 5, 10)) {
                                          return 'Invalid password!';
                                        }
                                        return null;
                                      },
                                      keyboardType: TextInputType.text,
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
                                                  BorderRadius.circular(20)),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade100)),
                                          prefixIcon: Icon(Icons.lock),
                                          suffixIcon: GestureDetector(
                                            onTap: () {
                                              controller.updateVisiblePass(
                                                  !controller.hidePass);
                                            },
                                            child: Icon(
                                              controller.hidePass
                                                  ? Icons.visibility
                                                  : Icons.visibility_off,
                                            ),
                                          ),
                                          hintText: '***********',
                                          hintStyle: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 15)),
                                    ),
                                  ),

                                  SizedBox(
                                    height: 10,
                                  ),
                                  // Container(
                                  //   decoration: BoxDecoration(
                                  //     borderRadius: BorderRadius.only(
                                  //       topRight: Radius.circular(10.0),
                                  //       bottomRight: Radius.circular(10.0),
                                  //       topLeft: Radius.circular(10.0),
                                  //       bottomLeft: Radius.circular(10.0),
                                  //     ),
                                  //     // color: Colors.grey[100],
                                  //     border: Border.all(
                                  //       color: Colors.grey.shade100,
                                  //       width: 2,
                                  //     ),
                                  //   ),
                                  //   child: TextFormField(
                                  //     obscureText: passwordVisible,
                                  //     validator: (value) {
                                  //       if (value!.isEmpty ||
                                  //           !value.contains('@')) {
                                  //         return 'Invalid password!';
                                  //       }
                                  //     },
                                  //     decoration: InputDecoration(
                                  //       border: InputBorder.none,
                                  //       hintText: "New Password",
                                  //       labelText: "New Password",
                                  //       helperText:
                                  //           "Password must contain special character",
                                  //       helperStyle:
                                  //           TextStyle(color: Colors.green),
                                  //       suffixIcon: IconButton(
                                  //         icon: Icon(passwordVisible
                                  //             ? Icons.visibility
                                  //             : Icons.visibility_off),
                                  //         onPressed: () {
                                  //           //  setState(
                                  //           //    () {
                                  //           //      passwordVisible = !passwordVisible;
                                  //           //    },
                                  //           //  );
                                  //         },
                                  //       ),
                                  //       alignLabelWithHint: false,
                                  //       filled: true,
                                  //     ),
                                  //     keyboardType:
                                  //         TextInputType.visiblePassword,
                                  //     textInputAction: TextInputAction.done,
                                  //   ),
                                  // ),

                                  // ---- confirm password text field

                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 1.0, right: 1.0, top: 3),
                                    child: TextFormField(
                                      controller: controller.confirmPassword,
                                      // autofocus: true,
                                      obscureText: !controller.hideConfPass,
                                      validator: (value) {
                                        if (!GetUtils.isLengthBetween(
                                            value, 5, 10)) {
                                          return 'Both Password Must be same!';
                                        }
                                        return null;
                                      },
                                      keyboardType: TextInputType.text,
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
                                                  BorderRadius.circular(20)),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade100)),
                                          prefixIcon: Icon(Icons.lock),
                                          suffixIcon: GestureDetector(
                                            onTap: () {
                                              controller.updateConfVisiblePass(
                                                  !controller.hideConfPass);
                                            },
                                            child: Icon(
                                              controller.hideConfPass
                                                  ? Icons.visibility
                                                  : Icons.visibility_off,
                                            ),
                                          ),
                                          hintText: '***********',
                                          hintStyle: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 15)),
                                    ),
                                  ),

                                  SizedBox(
                                    height: 10,
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text("Forget Password ?"),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),

                                  controller.showLoading
                                      ? Center(
                                          child: CircularProgressIndicator())
                                      : InkWell(
                                          onTap: () async {
                                            // print("Tapped");
                                            // if (true) {
                                            //   print("Ready to login");
                                            // }
                                            // GetUtils.isEmail(controller.email.text
                                            //         .toString()
                                            //         .trim())
                                            //     ? print("EMAIl valid")
                                            //     : print("Invalid meail");

                                            // if (controller.loginFormKey.currentState!
                                            //     .validate()) {
                                            //   if (controller.password.text
                                            //           .toString()
                                            //           .toLowerCase() ==
                                            //       controller.confirmPassword.text
                                            //           .toString()
                                            //           .toLowerCase()) {
                                            //     print(
                                            //         "====> Ready with Details to register user");
                                            //   } else {
                                            //     print(
                                            //         "====> Both password Must be same");
                                            //   }
                                            //   print("clicked on login");
                                            // }
                                            controller.checkLogin();
                                            controller.canLogin
                                                ? await ApiHelper.registerUser(
                                                    controller.email.text
                                                        .toString()
                                                        .trim(),
                                                    controller.name.text
                                                        .toString()
                                                        .trim(),
                                                    controller.password.text
                                                        .toString()
                                                        .trim(),
                                                    controller
                                                        .confirmPassword.text
                                                        .toString()
                                                        .trim(),
                                                  )
                                                // global.showSnackBar("Hurrah!",
                                                //     "You SuccesFully Registered",
                                                //     duration: Duration(seconds: 2))
                                                : showSnackBar("Ops!",
                                                    "Some Fields are missing",
                                                    duration:
                                                        Duration(seconds: 2));
                                            controller.updateLoding(false);
                                            // if (_formKey.currentState!.validate()) {
                                            //   // If the form is valid, display a snackbar. In the real world,
                                            //   // you'd often call a server or save the information in a database.
                                            //   ScaffoldMessenger.of(context)
                                            //       .showSnackBar(
                                            //     const SnackBar(
                                            //         content: Text('Processing Data')),
                                            //   );
                                            // }
                                          },
                                          child: Container(
                                            height: 60,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(23.0),
                                                bottomRight:
                                                    Radius.circular(23.0),
                                                topLeft: Radius.circular(23.0),
                                                bottomLeft:
                                                    Radius.circular(23.0),
                                              ),
                                              color: Colors.blue,
                                              // border: Border.all(
                                              //   // color: Colors.red,
                                              //   width: 2,
                                              // ),
                                            ),
                                            child: Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                "Sign up",
                                                style: TextStyle(
                                                    // fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                    fontSize: 19),
                                              ),
                                            ),
                                          ),
                                        ),

                                  SizedBox(
                                    height: 15,
                                  ),
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text("Login Account With"),
                                  ),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  // Row(
                                  //   // crossAxisAlignment:
                                  //   //     CrossAxisAlignment.center,
                                  //   mainAxisAlignment: MainAxisAlignment.center,
                                  //   children: [
                                  //     Icon(
                                  //       Icons.facebook,
                                  //       size: 50,
                                  //     ),
                                  //     SizedBox(
                                  //       width: 10,
                                  //     ),
                                  //     Icon(
                                  //       Icons.g_translate_sharp,
                                  //       size: 50,
                                  //     ),
                                  //   ],
                                  // ),
                                  // SizedBox(
                                  //   height: 12,
                                  // ),
                                  Row(
                                    // crossAxisAlignment:
                                    //     CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Want to create an account?"),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          // Get.delete<SignUpController>();
                                          // Get.to(() => LoginView());
                                          Get.offAllNamed(Routes.LOGIN);
                                        },
                                        child: Text(
                                          "Login",
                                          style: TextStyle(color: Colors.blue),
                                        ),
                                      ),
                                      // Icon(
                                      //   Icons.g_translate_sharp,
                                      //   size: 50,
                                      // ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 170,
                                  ),
                                ],
                              ),
                            ),
                          )
                        // ),

                        : SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),

      //       : SizedBox();
      // }
    );
  }
}
