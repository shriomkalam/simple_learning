import 'package:get/get.dart';

import 'view_sub_categories_controller.dart';

class ViewSubCategoriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ViewSubCategoriesController>(
      () => ViewSubCategoriesController(),
    );
  }
}
