import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/login/login_controller.dart';
import '../../global.dart' as global;

import '../baseroute/BaseRoute.dart';
import '../employees/total_employee.dart';
import '../login/login_controller.dart';
import 'schedule_controller.dart';

class ScheduleView extends BaseRoute {
  ScheduleView({Key? key});
  final ScheduleController homeController = Get.put(ScheduleController());
  final LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(child: Text("Schedule Page")),
        // appBar: AppBar(
        //   actions: [
        //     IconButton(
        //       onPressed: () {
        //         loginController.logout();
        //       },
        //       icon: Icon(Icons.logout),
        //       color: Colors.white,
        //     )
        //   ],
        //   backgroundColor: Colors.red.shade800,
        //   elevation: 0,
        //   title: const Text(
        //     'Self Learning App',
        //     style: TextStyle(color: Colors.white, fontSize: 23),
        //   ),
        //   centerTitle: true,
        // ),
        // body: GetBuilder<ScheduleController>(
        //   builder: (controller) {
        //     return ListView(
        //       primary: true,
        //       children: [
        //         Padding(
        //           padding: const EdgeInsets.all(15.0),
        //           child: Material(
        //             elevation: 3.5,
        //             borderRadius: BorderRadius.circular(10),
        //             child: TextField(
        //               // controller: employeeController.empFinder,
        //               onChanged: (value) {
        //                 // employeeController.filterEmp(value);
        //               },
        //               // autofocus: true,
        //               style:
        //                   TextStyle(color: Colors.grey.shade900, fontSize: 20),
        //               decoration: InputDecoration(
        //                 filled: true,
        //                 fillColor: Colors.grey.withOpacity(.2),
        //                 enabledBorder: OutlineInputBorder(
        //                   borderSide: BorderSide(
        //                     color: Colors.grey.shade100,
        //                   ),
        //                   borderRadius: BorderRadius.circular(10),
        //                 ),
        //                 border: OutlineInputBorder(
        //                   borderRadius: BorderRadius.circular(10),
        //                   borderSide: BorderSide(color: Colors.grey.shade100),
        //                 ),
        //                 prefixIcon: const Icon(Icons.search),
        //                 // suffixIcon: Icon(Icons.visibility_off),
        //                 hintText: 'Search ',
        //                 hintStyle:
        //                     const TextStyle(color: Colors.grey, fontSize: 15),
        //               ),
        //             ),
        //           ),
        //         ),
        //         ListView(
        //           shrinkWrap: true,
        //           children: [
        //             Row(
        //               mainAxisAlignment: MainAxisAlignment.end,
        //               children: [
        //                 TextButton(
        //                   onPressed: () {},
        //                   child: Text(
        //                     "All",
        //                     style: TextStyle(
        //                       color: Colors.grey,
        //                     ),
        //                   ),
        //                 ),
        //                 TextButton(
        //                   onPressed: () {},
        //                   child: Text(
        //                     "Categories",
        //                     style: TextStyle(
        //                       color: Colors.grey,
        //                     ),
        //                   ),
        //                 ),
        //                 TextButton(
        //                   onPressed: () {},
        //                   child: Text(
        //                     "Dialoges",
        //                     style: TextStyle(
        //                       color: Colors.grey,
        //                     ),
        //                   ),
        //                 ),
        //                 SizedBox(
        //                   width: 10,
        //                 ),
        //               ],
        //             ),
        //             GridView.builder(
        //               shrinkWrap: true, // new line
        //               itemCount: homeController.getColors.length,
        //               itemBuilder: (context, index) {
        //                 return GestureDetector(
        //                   onTap: () {
        //                     if (homeController.getTitles[index]
        //                             .toString()
        //                             .trim() ==
        //                         "Total Employee") {
        //                       Get.to(() => AllEmployee());
        //                     } else {
        //                       // print(homeController.getTitles[index].toString().trim());
        //                       global.showSnackBar("Working on",
        //                           "${homeController.getTitles[index].toString().trim()}",
        //                           duration: Duration(seconds: 1));
        //                     }
        //                   },
        //                   child: Padding(
        //                     padding:
        //                         const EdgeInsets.only(right: 10.0, left: 10.0),
        //                     child: ListView(
        //                       primary: false,
        //                       shrinkWrap: true,
        //                       children: [
        //                         Container(
        //                           height: 120,
        //                           decoration: BoxDecoration(
        //                             borderRadius: BorderRadius.all(
        //                               Radius.circular(8.0),
        //                             ),
        //                             // color: Colors.[100],
        //                             border: Border.all(
        //                               color: homeController.getColors[index],
        //                               width: 3,
        //                             ),
        //                           ),
        //                           padding: const EdgeInsets.all(15),
        //                           // color: Colors.teal[100],
        //                           // child: Icon(
        //                           //   homeController.getIcons[index],
        //                           //   size: 65,
        //                           // ),

        //                           // child: SizedBox(
        //                           //   height: 50,
        //                           //   child: ClipRRect(
        //                           //     borderRadius: BorderRadius.circular(10.0),
        //                           //     child: Image.asset(
        //                           //       // "assets/images/employee2.png",
        //                           //       // "assets/images/celebrations.png",
        //                           //       homeController.getImages[index],
        //                           //     ),
        //                           //   ),
        //                           // ),
        //                           child: Center(
        //                             child:
        //                                 Text(homeController.getTitles[index]),
        //                           ),
        //                         ),
        //                         // SizedBox(
        //                         //   height: 10,
        //                         // ),
        //                         // Expanded(
        //                         //     child:
        //                         //         Text(homeController.getTitles[index]))
        //                       ],
        //                     ),
        //                   ),
        //                 );
        //               },
        //               primary: false,
        //               padding: const EdgeInsets.all(5),
        //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //                   crossAxisCount: 2),
        //             ),
        //           ],
        //         ),
        //       ],
        //     );
        //   },
        // ),
      ),
    );
  }
}
