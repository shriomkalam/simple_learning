import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simple_learning/constants.dart';
import 'package:simple_learning/models/quickAddModel.dart';
import 'package:simple_learning/modules/home/home_controller.dart';
import 'package:simple_learning/modules/signup/signup_controller.dart';
import 'package:simple_learning/modules/sub_categories/create_sub_categories/sub_categories_controller.dart';

import '../../global.dart' as global;
import 'package:http/http.dart' as http;

import 'models/getAllCategoriesModel.dart';
import 'models/subCategoryModel.dart';
import 'models/viewSubCategoriesModel.dart';
import 'modules/bottomNav/bottom_nav_controller.dart';
import 'modules/bottomNav/bottom_nav_screen.dart';
import 'routes/app_pages.dart';

class ApiHelper {
  var signupController = Get.put(() => SignUpController());
  var homeController = Get.put(() => HomeController());
  // User Registration
  static Future<void> registerUser(
      String email, String name, String pass, String confirmPass) async {
    // Check if both password as same
    String url = Constants.BASE_URL + Constants.REGISTER;
    print("user: $name, email: $email, pass: $pass");
    print(url);
    if (pass == confirmPass) {
      var request = http.Request('POST', Uri.parse(url));
      request.body = json
          .encode({"name": "$name", "email": "$email", "password": "$pass"});
      request.headers.addAll(Constants.API_HEADER);

      print(request.body);
      print(request.headers);
      print("=======================");

      http.StreamedResponse response = await request.send();
      print(response.statusCode);
      print(response.headers);
      var res = await response.stream.bytesToString();

      print(res);
      if (response.statusCode == 201) {
        // print(request.headers);
        global.showSnackBar(
            "Registered User", "You have succesfully registered ",
            duration: Duration(seconds: 1));
        Get.find<SignUpController>().updateLoding(false);
      } else if (response.statusCode == 400) {
        print(response.reasonPhrase);

        global.showSnackBar(
            "User Exists", "User Already Exists with this email",
            duration: Duration(seconds: 1));
        Get.find<SignUpController>().updateLoding(false);
      } else {
        print(response.reasonPhrase);
        Get.find<SignUpController>().updateLoding(false);
      }
    } else {
      global.showSnackBar("Check Password", "Both password Must be Same",
          duration: Duration(seconds: 1));
    }

    Get.find<SignUpController>().updateLoding(false);
  }

  // User Login
  static Future<void> loginUser(String email, String pass) async {
    final getStorge = GetStorage();
    // Check if both password as same
    String url = Constants.BASE_URL + Constants.LOGIN;
    print(url);
    print("email: $email, pass: $pass");
    // if (pass == confirmPass) {
    var request = http.Request('POST', Uri.parse(url));
    request.body = json.encode({"email": "$email", "password": "$pass"});
    request.headers.addAll(Constants.API_HEADER);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      var res = await response.stream.bytesToString();
      print(res);
      print(request.headers);

      global.showSnackBar(
        "Loged In",
        "Users Loged In Succesfully",
        duration: Duration(seconds: 2),
      );

      var jsonData = jsonDecode(res);
      // print(jsonData);

      getStorge.write("token", jsonData["data"]["token"].toString());
      // getStorge.write("token", jsonData["data"]["token"].toString());
      Get.put(BottomNavController());
      Get.off(BottomNavScreen(pageIndex: 0));
    } else if (response.statusCode == 400) {
      print(response.reasonPhrase);
      global.showSnackBar("Incorrent", "Email or Password",
          duration: Duration(seconds: 1));
    } else {
      print(response.reasonPhrase);
    }

    // global.showSnackBar("Registered User", "You have succesfully registered ",
    //     duration: Duration(seconds: 1));
    // } else {
    //   global.showSnackBar("Check Password", "Both password Must be Same",
    //       duration: Duration(seconds: 1));
    // }
  }

  // user logout
  static void logout() {
    final getStorge = GetStorage();
    getStorge.erase();
    Get.offAllNamed(Routes.LOGIN);
  }

  // // create category
  // static void createCategory(String token, String categoryName,
  //     List<String> keywords, String Color) async {
  //   print("Passed token: $token");
  //   return;
  //   var headers = {
  //     'Authorization': 'Bearer $token',
  //     'Content-Type': 'application/json'
  //   };
  //   var request = http.Request(
  //       'POST', Uri.parse('http://3.110.219.9:8000/web/category/create'));
  //   request.body = json.encode({
  //     "name": "college",
  //     "keywords": keywords,
  //     "styles": [
  //       {"key": "font-size", "value": "2rem"},
  //       {"key": "background-color", "value": "amber"}
  //     ]
  //   });
  //   request.headers.addAll(headers);

  //   http.StreamedResponse response = await request.send();

  //   if (response.statusCode == 200) {
  //     print(await response.stream.bytesToString());
  //   } else {
  //     print(response.reasonPhrase);
  //   }
  // }

  // get all categories
  static Future<GetAllCategories> getAllCategories(String token) async {
    try {
      String url = Constants.BASE_URL + Constants.GET_ALL_CATEGORIES;
      var headers = {'Authorization': 'Bearer $token'};
      var request = http.Request('GET', Uri.parse('$url'));

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var res = await response.stream.bytesToString();
        GetAllCategories cat = GetAllCategories.fromJson(jsonDecode(res));

        return cat;
      } else {
        print(response.reasonPhrase);
        // return GetAllCategories();
      }
    } catch (e) {
      global.showSnackBar("Error", e.toString(),
          duration: Duration(seconds: 1));
    }
    return GetAllCategories();
  }

  // get specefic categories
  // static void getSpeceficCategories(String token, String categoryRootId) async {
  //   var headers = {'Authorization': 'Bearer $token'};
  //   var request = http.Request(
  //       'GET',
  //       Uri.parse(
  //           'http://3.110.219.9:8000/web/category/?rootId=63f71d41c7a2cb7522c6c5ed'));

  //   request.headers.addAll(headers);

  //   http.StreamedResponse response = await request.send();

  //   if (response.statusCode == 200) {
  //     print(await response.stream.bytesToString());
  //   } else {
  //     print(response.reasonPhrase);
  //   }
  // }

  static Future<void> createSubCategories(
    String token,
    String subCategoryName,
    // List<String> keywords,
    String color,
    String categoryRootId,
    List<String> keywords,
  ) async {
    var controller = Get.put(SubCategoriesController());
    controller.updateLoding(true);
    String url = Constants.BASE_URL + Constants.CREATE_SUB_CATEGORIES;
    print(categoryRootId);
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse('$url'));
    request.body = json.encode({
      "name": "$subCategoryName",
      "keywords": keywords,
      "styles": [
        {"key": "font-size", "value": "2rem"},
        {"key": "background-color", "value": "$color"}
      ],
      "rootId": "$categoryRootId"
    });
    request.headers.addAll(headers);

    // request.headers.addAll(headers);
    // print(request.body);
    // print(request.url);
    // print(request.headers);
    // return;

    http.StreamedResponse response = await request.send();
    var res = await response.stream.bytesToString();
    print(res.toString());
    print(response.statusCode.toString());

    if (response.statusCode == 201) {
      controller.updateLoding(false);
      global.showSnackBar(
          "SubCategory Added", "You have succesfully added sub category ",
          duration: Duration(seconds: 1));
    } else {
      controller.updateLoding(false);
      print(response.reasonPhrase);
    }

    controller.updateLoding(false);
  }

  // static Future<bool> updateSubCategories(
  //   String token,
  //   String subCategoryName,
  //   // List<String> keywords,
  //   String color,
  //   String categoryRootId,
  //   List<String> keywords,
  // ) async {
  //   var controller = Get.put(SubCategoriesController());
  //   controller.updateLoding(true);
  //   String url = Constants.BASE_URL + Constants.UPDATE_SUB_CATEGORIES;
  //   print(categoryRootId);
  //   var headers = {
  //     'Authorization': 'Bearer $token',
  //     'Content-Type': 'application/json'
  //   };
  //   var request = http.Request('POST', Uri.parse('$url'));
  //   request.body = json.encode({
  //     "name": "$subCategoryName",
  //     "keywords": keywords,
  //     "styles": [
  //       {"key": "font-size", "value": "2rem"},
  //       {"key": "background-color", "value": "$color"}
  //     ],
  //     "rootId": "$categoryRootId"
  //   });
  //   request.headers.addAll(headers);

  //   // request.headers.addAll(headers);
  //   // print(request.body);
  //   // print(request.url);
  //   // print(request.headers);
  //   // return;

  //   http.StreamedResponse response = await request.send();
  //   var res = await response.stream.bytesToString();
  //   print(res.toString());
  //   print(response.statusCode.toString());

  //   if (response.statusCode == 201) {
  //     controller.updateLoding(false);
  //     global.showSnackBar(
  //         "SubCategory Added", "You have succesfully added sub category ",
  //         duration: Duration(seconds: 1));
  //     return true;
  //   } else {
  //     controller.updateLoding(false);
  //     print(response.reasonPhrase);
  //   }

  //   controller.updateLoding(false);
  //   return false;
  // }

  static Future<List<SubCategory>> getSubCategories(
      String token, String categoryId) async {
    try {
      String url = Constants.BASE_URL + Constants.GET_SUB_CATEGORIES;
      var headers = {'Authorization': 'Bearer $token'};
      var request = http.Request('GET', Uri.parse('$url$categoryId'));

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      var res = await response.stream.bytesToString();
      print(response.statusCode.toString());
      // print(res.toString());

      if (response.statusCode == 200) {
        ViewSubCategory subCategory = ViewSubCategory.fromJson(jsonDecode(res));
        List<SubCategory> subCategoryList = [];
        // SubCategory.fromJson(jsonEncode(subCategory.data!.record!));
        subCategory.data!.record!.forEach((element) {
          subCategoryList.add(SubCategory.fromJson(element.toJson()));
        });
        // print(subCategory.data!.record![0].name);
        // print(subCategory.data!.record![0].styles![1].value);  // color
        // controller.updateLoding(false);
        subCategoryList.isEmpty
            ? global.showSnackBar("No Item Found", "",
                duration: Duration(seconds: 2))
            : global.showSnackBar("Item Found", "",
                duration: Duration(seconds: 1));

        return subCategoryList;
      } else {
        // controller.updateLoding(false);
        print(response.reasonPhrase);
      }

      // controller.updateLoding(false);
    } catch (e) {
      print(e);
    }

    return [];
  }

  static Future<bool> createCategories(String token, String category,
      String color, List<String> keywords) async {
    String url = Constants.BASE_URL + Constants.CREATE_CATEGORIES;
    // var headers = {
    //   'Authorization': 'Bearer $token',
    //   'Content-Type': 'application/json'
    // };
    print(token);
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json'
    };

    var request = http.Request('POST', Uri.parse('$url'));
    request.body = json.encode({
      "name": "$category",
      "keywords": keywords,
      "styles": [
        {"key": "font-size", "value": "2rem"},
        {"key": "background-color", "value": "$color"}
      ]
    });

    request.headers.addAll(headers);
    print(request.body);
    print(request.url);
    print(request.headers);
    // return true;

    http.StreamedResponse response = await request.send();
    var res = await response.stream.bytesToString();
    print(jsonDecode(res).toString());
    print(response.statusCode.toString());
    if (response.statusCode == 201) {
      // global.showSnackBar("HUrrah!", "New Category Added",
      // duration: Duration(seconds: 1));
      // Get.back();
      return true;
      // print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
    }

    return true;
  }

  static Future<bool> updateCategories(String token, String category,
      String color, List<String> keywords, String categoryId) async {
    String url =
        Constants.BASE_URL + Constants.CREATE_CATEGORIES + "/$categoryId";
    // var headers = {
    //   'Authorization': 'Bearer $token',
    //   'Content-Type': 'application/json'
    // };
    print(token);
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json'
    };

    var request = http.Request(
        'PATCH', Uri.parse('http://3.110.219.9:8000/web/category/$categoryId'));
    request.body = json.encode({
      "name": "$category",
      "keywords": keywords,
      "styles": [
        {"key": "font-size", "value": "2rem"},
        {"key": "background-color", "value": "$color"}
      ]
    });

    request.headers.addAll(headers);
    print(request.body);
    // print(request.url);
    // print(request.headers);
    // // return true;

    http.StreamedResponse response = await request.send();
    var res = await response.stream.bytesToString();
    print(jsonDecode(res).toString());
    print("Response status: ${response.statusCode.toString()}");
    if (response.statusCode == 200) {
      // global.showSnackBar("HUrrah!", "New Category Added",
      // duration: Duration(seconds: 1));
      // Get.back();
      return true;
      // print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
    }

    return false;
  }

  static Future<bool> deleteCategories(String token, String category,
      String color, List<String> keywords, String categoryId) async {
    String url =
        Constants.BASE_URL + Constants.CREATE_CATEGORIES + "/$categoryId";
    // var headers = {
    //   'Authorization': 'Bearer $token',
    //   'Content-Type': 'application/json'
    // };
    // print(token);
    // var headers = {
    //   'Authorization': 'Bearer $token',
    //   'Content-Type': 'application/json'
    // };

    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request('DELETE',
        Uri.parse('http://3.110.219.9:8000/web/category/$categoryId'));
    request.body = '''''';
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      print(await response.stream.bytesToString());
      return true;
    } else {
      print(response.reasonPhrase);
    }

    // var request = http.Request('DELETE', Uri.parse('$url'));

    // request.body = '''''';

    // request.headers.addAll(headers);
    // print("=====> Data: ${request.body}");
    // print("=====> Data: ${request.url}");
    // print("=====> Data: ${request.headers}");
    // // return true;

    // http.StreamedResponse response = await request.send();
    // var res = await response.stream.bytesToString();
    // // print(jsonDecode(res).toString());
    // print("status code : ${response.statusCode.toString()}");
    // // if (response.statusCode == 200) {
    // //   // global.showSnackBar("HUrrah!", "New Category Added",
    // //   // duration: Duration(seconds: 1));
    // //   // Get.back();
    // //   return true;
    // //   // print(await response.stream.bytesToString());
    // // } else {
    // //   print(response.reasonPhrase);
    // // }

    return false;
  }

  static Future<bool> addQuickType(String token, String detail) async {
    String url = Constants.BASE_URL + Constants.ADD_QUICKADD;
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse('$url'));
    request.body = json.encode({"type": "QUICKADD", "content": "$detail"});
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var res = await response.stream.bytesToString();
    print(response.statusCode.toString());
    print(res.toString());

    if (response.statusCode == 201) {
      // global.showSnackBar("Hurrah!", "Quick Type Added",
      //     duration: Duration(seconds: 1));
      return true;
      // print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
    }
    return false;
  }

  static Future<List> getQuickType(String token) async {
    String url = Constants.BASE_URL + Constants.GET_QUICKADD;
    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request('GET', Uri.parse('$url'));
    request.body = '''''';
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var res = await response.stream.bytesToString();
    print(response.statusCode.toString());
    // print(jsonDecode(res.toString())["data"]["record"]);

    if (response.statusCode == 200) {
      // global.showSnackBar("Hurrah!", "Quick Type Added",
      //     duration: Duration(seconds: 1));
      List lst = jsonDecode(res.toString())["data"]["record"] as List;
      lst.forEach((element) {
        print(element["content"]);
      });
      return lst;
      // print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
    }
    return [];
  }

  static Future<GetAllCategories> fetchSearchList(
      String word, String token) async {
    String url = Constants.BASE_URL + Constants.GET_SEARCHLIST;
    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request('GET', Uri.parse('$url$word'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var res = await response.stream.bytesToString();
    print(response.statusCode.toString());
    print(jsonDecode(res.toString()));

    if (response.statusCode == 201) {
      // List lst = jsonDecode(res.toString())["data"]["record"] as List;
      GetAllCategories cat = GetAllCategories.fromJson(jsonDecode(res));
      cat.data!.record!.forEach((element) {
        print(element.name);
      });
      return cat;
    } else {
      print(response.reasonPhrase);
    }

    return GetAllCategories();
  }
}
