import 'dart:math';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/home/home_view.dart';

import '../../apiHelper.dart';
import '../../global.dart';
import '../../routes/app_pages.dart';
import '../baseroute/BaseRoute.dart';
import '../signup/signup_view.dart';
import 'login_controller.dart';

class LoginView extends BaseRoute {
  // final GlobalKey<FormState> _formKey = GlobalKey();
  // TextEditingController empId = TextEditingController();
  bool passwordVisible = false;

  final LoginController loginController = Get.put(LoginController());

  LoginView({Key? key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/login_bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 170.0),
          child: Container(
            child: ListView(
              physics: BouncingScrollPhysics(),
              children: [
                GetBuilder<LoginController>(
                  builder: (controller) {
                    return loginController.isLoanLoaded
                        ? Form(
                            // key: _formKey,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            key: controller.loginFormKey,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 15.0, left: 15, right: 15),
                              child: Column(
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Login with Email ID",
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
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 1.0, right: 1.0, top: 3),
                                    child: TextFormField(
                                      // controller: controller.empFinder,
                                      // autofocus: true,
                                      // validator: (value) {
                                      //   if (value!.isEmpty ||
                                      //       !value.contains('@')) {
                                      //     return 'Please Enter Employee ID';
                                      //   }
                                      // },
                                      controller: controller.email,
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

                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 1.0, right: 1.0, top: 3),
                                    child: TextFormField(
                                      // controller: controller.empFinder,
                                      // autofocus: true,
                                      obscureText: !controller.hidePass,
                                      controller: controller.password,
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
                                  // ------------------------
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text("Forget Password ?"),
                                  ),
                                  SizedBox(
                                    height: 30,
                                  ),
                                  controller.showLoading
                                      ? Center(
                                          child: CircularProgressIndicator())
                                      : InkWell(
                                          onTap: () async {
                                            // if (_formKey.currentState!.validate()) {
                                            //   print("clicked on login");
                                            // }
                                            controller.checkLogin();
                                            controller.canLogin
                                                ? await ApiHelper.loginUser(
                                                    controller.email.text
                                                        .toString()
                                                        .trim(),
                                                    // controller.name.text
                                                    //     .toString()
                                                    //     .trim(),
                                                    controller.password.text
                                                        .toString()
                                                        .trim(),
                                                    // controller.confirmPassword.text
                                                    //     .toString()
                                                    //     .trim(),
                                                  )
                                                // global.showSnackBar("Hurrah!",
                                                //     "You SuccesFully Registered",
                                                //     duration: Duration(seconds: 2))
                                                : showSnackBar("Ops!",
                                                    "Some Fields are missing",
                                                    duration:
                                                        Duration(seconds: 2));
                                            controller.updateLoding(false);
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
                                                "Login",
                                                style: TextStyle(
                                                    // fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                    fontSize: 19),
                                              ),
                                            ),
                                          ),
                                        ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  // Align(
                                  //   alignment: Alignment.center,
                                  //   child: Text("Login Account With"),
                                  // ),
                                  // Align(
                                  //   alignment: Alignment.center,
                                  //   child: GestureDetector(
                                  //     onTap: () {
                                  //       loginController.login();
                                  //       Get.offNamed(Routes.HOME);
                                  //     },
                                  //     child: Text(
                                  //       "Login with credentials demo",
                                  //       style: TextStyle(color: Colors.blue),
                                  //     ),
                                  //   ),
                                  // ),
                                  // SizedBox(
                                  //   height: 20,
                                  // ),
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
                                  SizedBox(
                                    height: 10,
                                  ),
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
                                          // Get.delete<LoginController>();
                                          // Get.to(() => SignUpView());
                                          Get.offAllNamed(Routes.SIGNUP);
                                        },
                                        child: Text(
                                          "sign up",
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
                                    height: 150,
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
      // ),

      //       : SizedBox();
      // }
    );
  }
}
