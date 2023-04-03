import 'package:get/get.dart';
// import 'package:simple_learning/modules/bottomNav/bottom_nav_controller.dart';

import 'bottom_nav_controller.dart';

// import 'home_controller.dart';

class SubCategoriesBottomNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubCategoriesBottomNavController>(
      () => SubCategoriesBottomNavController(),
    );
  }
}
