import 'package:get/get.dart';

import 'create_prompt_controller.dart';

class CreatePromptBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePromptController>(
      () => CreatePromptController(),
    );
  }
}
