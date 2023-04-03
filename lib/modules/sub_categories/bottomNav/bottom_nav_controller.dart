import 'package:get/get.dart';

enum BnbItem {
  createSubCat,
  createFlow,
  changeCategory,
  createRelationship,
  createPrompt,
  more
}

class SubCategoriesBottomNavController extends GetxController {
  static SubCategoriesBottomNavController get to => Get.find();

  @override
  void onInit() {
    super.onInit();
  }

  var currentPage = BnbItem.createSubCat.obs;
  void changePage(BnbItem bnbItem) {
    print("name:${bnbItem.name}");
    currentPage.value = bnbItem;
  }
}
