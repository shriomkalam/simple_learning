import 'package:get/get.dart';

import 'add_flow_controller.dart';

class AddFlowBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddFlowController>(
      () => AddFlowController(),
    );
  }
}
