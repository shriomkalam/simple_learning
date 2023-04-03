import 'package:get/get.dart';

import 'introduction_controller.dart';
// import 'package:staffin/app/modules/introduction/introduction_controller.dart';
// import 'package:staffin/app/modules/signup/signup_controller.dart';

class IntroductionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IntroductionController>(
      () => IntroductionController(),
    );
  }
}
