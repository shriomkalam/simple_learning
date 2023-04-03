import 'package:get/get.dart';
import 'package:simple_learning/modules/bottomNav/bottom_nav_binding.dart';
import 'package:simple_learning/modules/bottomNav/bottom_nav_screen.dart';

import '../modules/add_flow/add_flow_binding.dart';
import '../modules/add_flow/add_flow_view.dart';
import '../modules/employees/employee_binding.dart';
import '../modules/employees/total_employee.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/introduction/introduction_binding.dart';
import '../modules/introduction/introduction_screen.dart';
import '../modules/login/login_binding.dart';
import '../modules/login/login_view.dart';
import '../modules/signup/signup_binding.dart';
import '../modules/signup/signup_view.dart';
import '../modules/splash/splash_binding.dart';
import '../modules/splash/splash_view.dart';
import '../modules/sub_categories/create_sub_categories/sub_categories_binding.dart';
import '../modules/sub_categories/create_sub_categories/sub_categories_view.dart';
import '../modules/view_sub_categories/view_sub_categories_binding.dart';
import '../modules/view_sub_categories/view_sub_categories_controller.dart';
import '../modules/view_sub_categories/view_sub_categories_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      // page: () => HomeView(),
      // binding: HomeBinding(),
      page: () => BottomNavScreen(pageIndex: 0),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.SUBCATEGORIES,
      page: () => SubCategoriesView(),
      binding: SubCategoriesBinding(),
    ),
    GetPage(
      name: _Paths.INTRODUCTION,
      page: () => IntroductionScreen1(),
      binding: IntroductionBinding(),
    ),
    GetPage(
      name: _Paths.ALL_EMPLOYEE,
      page: () => AllEmployee(),
      binding: EmployeeBinding(),
    ),
    GetPage(
      name: _Paths.VIEWSUBCATEGORIES,
      page: () => ViewSubCategoriesView(),
      binding: ViewSubCategoriesBinding(),
    ),
    GetPage(
      name: _Paths.ADD_FLOW,
      page: () => AddFlowView(),
      binding: AddFlowBinding(),
    ),
  ];
}
