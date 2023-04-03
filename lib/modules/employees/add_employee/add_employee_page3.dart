import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:staffin/app/modules/baseroute/BaseRoute.dart';
import '../../baseroute/BaseRoute.dart';
// import 'package:staffin/app/modules/employees/add_employee/add_employee_page4.dart';
// import 'package:staffin/app/modules/employees/add_employee_page2.dart';
import '../employee_controller.dart';
import 'add_employee_page2.dart';
import 'package:intl/intl.dart';
import '../../../global.dart' as global;
import 'add_employee_page4.dart';

enum Status { Active, Inactive }

class AddEmployeeView3 extends BaseRoute {
  // Gender _gender = Gender.male;
  Status _status = Status.Active;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       loginController.logout();
        //     },
        //     icon: Icon(Icons.logout),
        //     color: Colors.black,
        //   )
        // ],
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Padding(
          padding: EdgeInsets.only(top: 15.0),
          child: Text(
            'Company Details',
            style: TextStyle(color: Colors.black, fontSize: 23),
          ),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<EmployeeController>(builder: (controller) {
        return ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            // // ----------- Image Picker ---------------
            // Center(
            //   child: Image.asset(
            //     'assets/images/image_picker.png',
            //     width:
            //         200, // set the width of the image as per your requirement
            //     height:
            //         200, // set the height of the image as per your requirement
            //   ),
            // ),
            // ----------- FULL NAME ---------------
            const Padding(
              padding: EdgeInsets.only(left: 20.0, top: 25),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Employee Id",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withOpacity(.2),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.grey.shade100)),
                    prefixIcon: Icon(Icons.fingerprint),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: '123456',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- Department ---------------
            const Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Department",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.text,
                style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withOpacity(.2),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.grey.shade100)),
                    prefixIcon: Icon(Icons.apartment),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Information Technology',
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- Designation ---------------
            const Padding(
              padding: EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Designation",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.text,
                style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withOpacity(.2),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.grey.shade100)),
                    prefixIcon: const Icon(Icons.bolt),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'UI UX Designer',
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- Date of JOining ---------------
            const Padding(
              padding: EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Date of Joining",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                onTap: () async {
                  var date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100));
                  if (date != null) {
                    global.showSnackBar(
                        "Picked", "${DateFormat('MM/dd/yyyy').format(date)}",
                        duration: Duration(seconds: 3));
                  }
                },

                readOnly: true,
                // controller: controller.empFinder,
                // autofocus: true,
                style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withOpacity(.2),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.grey.shade100)),
                    // prefixIcon: Icon(Icons.call),
                    suffixIcon: const Icon(Icons.date_range),
                    hintText: 'DD/MM/YYYY',
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- Credit Leaves ---------------
            const Padding(
              padding: EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Credit Leaves",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.withOpacity(.2),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.grey.shade100)),
                    // prefixIcon: Icon(Icons.location_on),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: '10',
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- Status ---------------
            const Padding(
              padding: EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Status",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Wrap(
              direction: Axis.horizontal,
              children: <Widget>[
                RadioListTile<Status>(
                  title: const Text('Male'),
                  value: Status.Active,
                  groupValue: _status,
                  onChanged: (Status? value) {
                    // setState(() {
                    //   _status = value;
                    // });
                  },
                ),
                RadioListTile<Status>(
                  title: const Text('Female'),
                  value: Status.Inactive,
                  groupValue: _status,
                  onChanged: (Status? value) {
                    // setState(() {
                    //   _status = value;
                    // });
                  },
                ),
                // RadioListTile<Gender>(
                //   title: Text('Other'),
                //   value: Gender.other,
                //   groupValue: _gender,
                //   onChanged: (Gender? value) {
                //     // setState(() {
                //     //   _gender = value;
                //     // });
                //   },
                // ),
              ],
            ),
            // Padding(
            //   padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
            //   child: TextField(
            //     controller: controller.empFinder,
            //     // autofocus: true,
            //     style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
            //     decoration: InputDecoration(
            //         filled: true,
            //         fillColor: Colors.grey.withOpacity(.2),
            //         enabledBorder: OutlineInputBorder(
            //             borderSide: BorderSide(
            //               color: Colors.grey.shade100,
            //             ),
            //             borderRadius: BorderRadius.circular(20)),
            //         border: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(20),
            //             borderSide: BorderSide(color: Colors.grey.shade100)),
            //         prefixIcon: Icon(Icons.search),
            //         // suffixIcon: Icon(Icons.visibility_off),
            //         hintText: 'Date of Birth',
            //         hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
            //   ),
            // ),
            // // ----------- PERMANENT ADDRESS ---------------
            // const Padding(
            //   padding: EdgeInsets.only(left: 20.0, top: 10),
            //   child: Align(
            //     alignment: Alignment.centerLeft,
            //     child: Text(
            //       "Permanent Address",
            //       style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            //     ),
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
            //   child: TextField(
            //     controller: controller.empFinder,
            //     // autofocus: true,
            //     style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
            //     decoration: InputDecoration(
            //         filled: true,
            //         fillColor: Colors.grey.withOpacity(.2),
            //         enabledBorder: OutlineInputBorder(
            //             borderSide: BorderSide(
            //               color: Colors.grey.shade100,
            //             ),
            //             borderRadius: BorderRadius.circular(20)),
            //         border: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(20),
            //             borderSide: BorderSide(color: Colors.grey.shade100)),
            //         prefixIcon: const Icon(Icons.location_on),
            //         // suffixIcon: Icon(Icons.visibility_off),
            //         hintText: 'Permanent Address',
            //         hintStyle:
            //             const TextStyle(color: Colors.grey, fontSize: 15)),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Container(
                    width: Get.width,
                    // height: 200,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        // --------- first container
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                              // bottomLeft: Radius.circular(30),
                              // bottomRight: Radius.circular(30),
                            ),
                            border: Border.all(
                              color: Colors.blue.shade100,
                              width: 1,
                            ),
                          ),
                          // color: Colors.orange,
                          height: 55,
                          child: const Center(
                            child: Text(
                              "Salary",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        // -------- second container
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                              // topLeft: Radius.circular(30),
                              // topRight: Radius.circular(30),
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30),
                            ),
                            border: Border.all(
                              color: Colors.blue.shade100,
                              width: 1,
                            ),
                            // Set a border for each side of the box
                            // border: const Border(
                            //     top:
                            //         BorderSide(width: 15, color: Colors.yellow),
                            //     right:
                            //         BorderSide(width: 20, color: Colors.purple),
                            //     bottom:
                            //         BorderSide(width: 25, color: Colors.green),
                            //     left:
                            //         BorderSide(width: 18, color: Colors.black)),
                          ),
                          // color: Colors.orange,
                          // height: 40,
                          child: Column(
                            children: [
                              // ----------- Basic ---------------
                              const Padding(
                                padding: EdgeInsets.only(left: 20.0, top: 10),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Basic",
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 15.0, right: 15.0, top: 10),
                                child: TextField(
                                  controller: controller.empFinder,
                                  // autofocus: true,
                                  keyboardType: TextInputType.number,
                                  style: TextStyle(
                                      color: Colors.grey.shade900,
                                      fontSize: 20),
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: Colors.grey.withOpacity(.2),
                                      enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade100,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade100)),
                                      // prefixIcon: Icon(Icons.location_on),
                                      // suffixIcon: Icon(Icons.visibility_off),
                                      hintText: '3000 /Month',
                                      hintStyle: const TextStyle(
                                          color: Colors.grey, fontSize: 15)),
                                ),
                              ),

                              // ----------- Hourly Rate ---------------
                              const Padding(
                                padding: EdgeInsets.only(left: 20.0, top: 10),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Hourly Rate",
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 15.0,
                                  right: 15.0,
                                  top: 10,
                                  bottom: 20,
                                ),
                                child: TextField(
                                  controller: controller.empFinder,
                                  // autofocus: true,
                                  keyboardType: TextInputType.number,
                                  style: TextStyle(
                                      color: Colors.grey.shade900,
                                      fontSize: 20),
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: Colors.grey.withOpacity(.2),
                                      enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade100,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade100)),
                                      // prefixIcon: Icon(Icons.location_on),
                                      // suffixIcon: Icon(Icons.visibility_off),
                                      hintText: '3000 /Hour',
                                      hintStyle: const TextStyle(
                                          color: Colors.grey, fontSize: 15)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ----------- SUBMIT BUTTON ---------------
            // PrimaryTextButton(
            //       text: "SUBMIT ",
            //       voidCallback: () {
            //         personalLoanController.submitMoreBacicDetailPL();
            //       },
            //     ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => AddEmployeeView4());
                  // submit button onPressed function
                  // Get.to(() => AddEmployeeView2());
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  backgroundColor: Colors.indigoAccent,
                  // onPrimary: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Next'),
              ),
            ),
          ],
        );
      }),
    );
  }
}
