// import 'package:staffin/app/modules/baseroute/BaseRoute.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../global.dart' as global;
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page1.dart';
// import 'package:staffin/app/modules/employees/employee_controller.dart';

import '../baseroute/BaseRoute.dart';
import '../home/home_controller.dart';
import 'employee_controller.dart';

class AllEmployee extends BaseRoute {
  final EmployeeController employeeController = Get.put(EmployeeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {
      //     Get.to(() => AddEmployeeView());
      //   },
      //   icon: const Padding(
      //     padding: EdgeInsets.only(
      //       left: 8.0,
      //     ),
      //     child: Icon(Icons.add),
      //   ),
      //   label: Container(),
      //   backgroundColor: Colors.indigoAccent,
      // ),
      // -------------------------------
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.blue,
      //   //     shape: BeveledRectangleBorder(
      //   //       borderRadius: BorderRadius.zero
      //   //  ),

      //   // shape: ShapeDecoration(
      //   //       shape: RoundedRectangleBorder(
      //   //       side:new  BorderSide(color: Color(0xFF2A8068)),
      //   //       borderRadius: new BorderRadius.all(new Radius.circular(4))),
      //   //       color: Color(0xFF2A8068)),
      //   onPressed: () {
      //     // if (introductionController.currentIndex >= 2) {
      //     //   Get.offNamed(Routes.LOGIN);
      //     //   return;
      //     // }
      //     Get.to(() => AddEmployeeView());
      //     // introductionController.incrementCurrentIndex();
      //     print("Pressed on floating button");
      //   },
      //   child: Text(
      //     "+",
      //     style: TextStyle(fontSize: 40, color: Colors.white),
      //   ),
      // ),
      // ---------------------------------------------
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Do something when the FAB is pressed
        },
        elevation: 4.0,
        // backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
          side: BorderSide(color: Colors.transparent),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue.shade400, Colors.blue.shade200],
            ),
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Icon(Icons.add),
        ),
      ),

      appBar: AppBar(
        // automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Padding(
            padding: const EdgeInsets.only(top: 15.0, left: 10),
            child: Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
          ),
          onPressed: () {
            Get.back();
            // Do something when the back button is pressed
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Padding(
          padding: EdgeInsets.only(top: 15.0),
          child: Text(
            'Total Employee',
            style: TextStyle(color: Colors.black, fontSize: 23),
          ),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<EmployeeController>(
        builder: (controller) {
          return ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: TextField(
                  // controller: employeeController.empFinder,
                  onChanged: (value) {
                    employeeController.filterEmp(value);
                    // employeeController.findEmployeeList.refresh();
                  },
                  // autofocus: true,
                  style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withOpacity(.2),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey.shade100,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey.shade100),
                    ),
                    prefixIcon: const Icon(Icons.search),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Search Employee',
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ),
              ),
              // (employeeController.empFinder.text != "" ||
              //         employeeController.empFinder.text != null)
              //     ?
              Container(
                child: ListView.builder(
                  primary: false,
                  shrinkWrap: true,
                  itemCount: employeeController.getFilteredList.length,
                  itemBuilder: (context, index) {
                    return employeeCard(
                      active: employeeController.getFilteredList[index].active,
                      department:
                          employeeController.getFilteredList[index].department,
                      designation:
                          employeeController.getFilteredList[index].designation,
                      dob: employeeController.getFilteredList[index].dob,
                      eid: employeeController.getFilteredList[index].eid,
                      experience: employeeController.getFilteredList[index].exp,
                      name: employeeController.getFilteredList[index].ename,
                      img: employeeController.getFilteredList[index].image,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget employeeCard({
    required bool active,
    required String name,
    required String dob,
    required String eid,
    required String department,
    required String designation,
    required String experience,
    required String img,
  }) {
    // print("# # # # $img");
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                top: 30.0, left: 10, right: 10, bottom: 10),
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blue,
                borderRadius: const BorderRadius.all(Radius.circular(28.0)),
                // color: Colors.[100],
                border: Border.all(
                  color: Colors.blue.shade100,
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 15.0, left: 6),
                          child: Text(
                            name.trim(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                global.showSnackBar(
                                  "Edit Section is under work",
                                  name,
                                  duration: const Duration(seconds: 2),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  // color: Colors.green.shade400,
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.green.shade600,
                                      Colors.green.shade300
                                    ],
                                  ),
                                  // color: Colors.blue,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(8.0)),
                                  // color: Colors.[100],
                                  border: Border.all(
                                    color: Colors.green.shade400,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  // child: Icon(
                                  //   Icons.edit,
                                  //   color: Colors.white,
                                  //   size: 20,
                                  // ),

                                  child: Container(
                                    height: 20,
                                    child: Image.asset("assets/icons/edit.png"),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                global.showSnackBar(
                                  "Deleting ",
                                  name,
                                  duration: const Duration(seconds: 2),
                                );
                                // global.showOnlyLoaderDialog(Get.context);
                                Get.find<EmployeeController>()
                                    .removeEmpById(eid.trim());

                                // global.hideLoader();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  // color: Colors.red.shade200,
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.red.shade300,
                                      Colors.red.shade100
                                    ],
                                  ),
                                  // color: Colors.blue,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(8.0)),
                                  // color: Colors.[100],
                                  border: Border.all(
                                    color: Color.fromARGB(255, 253, 159, 159),
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  // child: Icon(
                                  //   Icons.delete,
                                  //   color: Colors.white,
                                  //   size: 20,
                                  // ),
                                  child: Container(
                                    height: 20,
                                    child:
                                        Image.asset("assets/icons/trash.png"),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Wrap(
                      children: [
                        Text("Date of birth - $dob  "),
                        const SizedBox(
                          height: 20,
                        ),
                        Text("Emp. ID - $eid  "),
                        const SizedBox(
                          height: 20,
                        ),
                        Text("Department - $department  "),
                        const SizedBox(
                          height: 20,
                        ),
                        Text("Designation - $designation  "),
                        const SizedBox(
                          height: 20,
                        ),
                        Text("At work - $experience  "),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        // color: Colors.blue,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(28.0)),
                        // color: Colors.[100],
                        border: Border.all(
                          color: Colors.blue,
                          width: 1,
                        ),
                      ),
                      width: Get.context!.width * 0.37,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 3.0,
                          right: 3.0,
                        ),
                        child: ListTileTheme(
                          dense: true,
                          child: ExpansionTile(
                            title: active
                                ? const Text(
                                    'Active',
                                    style: TextStyle(
                                      color: Colors.green,
                                    ),
                                  )
                                : const Text(
                                    "Deactive",
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                            // subtitle: active
                            //     ? Text('User is Active')
                            //     : Text("User is Deactive"),
                            children: <Widget>[
                              ListTile(
                                title: active
                                    ? const Text(
                                        'Deactive',
                                        style: TextStyle(
                                          color: Colors.red,
                                        ),
                                      )
                                    : const Text(
                                        "Active",
                                        style: TextStyle(
                                          color: Colors.green,
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 40,
            top: 3.5,
            // child: Icon(
            //   Icons.person,
            //   size: 50,
            // ),
            child: SizedBox(
              height: 50,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Image.asset(
                  // "assets/images/employee2.png",
                  img,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
