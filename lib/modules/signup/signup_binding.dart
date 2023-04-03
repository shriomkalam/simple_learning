import 'package:get/get.dart';
// import 'package:staffin/app/modules/signup/signup_controller.dart';

import 'signup_controller.dart';

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController>(
      () => SignUpController(),
    );
  }
}
