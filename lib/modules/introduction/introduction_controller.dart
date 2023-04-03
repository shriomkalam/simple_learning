// import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:get/get.dart';

import '../network_controller.dart';
//controllers
// import 'package:staffin/controllers/networkController.dart';
//views

class IntroductionController extends GetxController {
  // getxcontroller instance
  NetworkController networkController = Get.put(NetworkController());
  late int selectedPage;
  int currentIndex = 0.obs();

  List<String> _titles = ['Welcome To ', 'Welcome To ', 'Welcome To '].obs();

  final List<String> _subtitles = [
    'At Staffin,we provide you with complete assistance to make personal finance decisions easy',
    'Our experts across different states can help you decide the most-suited financial products',
    'We ensure complete transparency and help you make complex decisions simple for you'
  ].obs();

  final List<String> _imageUrl = [
    'assets/images/intro_bg1.png',
    'assets/images/intro_bg2.png',
    'assets/images/intro_bg3.png',
  ].obs();

  List<String> get getTitles => _titles;
  List<String> get getImageUrls => _imageUrl;
  List<String> get getSubTitles => _subtitles;

  @override
  void onInit() async {
    _init();
    super.onInit();
  }

  void setPage(int page) {
    selectedPage = page;
    update();
  }

  void incrementCurrentIndex() {
    currentIndex++;
    update();
  }

  void setCurrentIndex(int index) {
    currentIndex = index;
    update();
  }

  @override
  void onClose() {
    super.onClose();
  }

  _init() {}
}
