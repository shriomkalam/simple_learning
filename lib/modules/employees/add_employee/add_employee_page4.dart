import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:staffin/app/global.dart';
// import 'package:staffin/app/modules/baseroute/BaseRoute.dart';
import '../../baseroute/BaseRoute.dart';
import '../employee_controller.dart';
import '../../../global.dart' as global;
// import 'add_employee_page3.dart';

// enum Gender { male, female, other }

class AddEmployeeView4 extends BaseRoute {
  // Gender _gender = Gender.male;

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
        title: Padding(
          padding: const EdgeInsets.only(top: 15.0),
          child: const Text(
            'Bank Details',
            style: TextStyle(color: Colors.black, fontSize: 23),
          ),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<EmployeeController>(builder: (controller) {
        return ListView(
          physics: BouncingScrollPhysics(),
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
            // ----------- Account Holder Name ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 25),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Account Holder Name",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.name,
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
                    prefixIcon: Icon(Icons.person),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Virat Kohli',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- Account Number ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Account Number",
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
                    prefixIcon: Icon(Icons.dialpad),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: '12345678',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- IFSC Code ---------------
            const Padding(
              padding: EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "IFSC Code",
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
                    prefixIcon: Icon(Icons.key),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'IFSC Code',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // // ----------- MALE/FEMALE ---------------
            // // Padding(
            // //   padding: const EdgeInsets.only(left: 20.0, top: 10),
            // //   child: Align(
            // //     alignment: Alignment.centerLeft,
            // //     child: Text(
            // //       "Gender",
            // //       style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            // //     ),
            // //   ),
            // // ),
            // // Wrap(
            // //   direction: Axis.horizontal,
            // //   children: <Widget>[
            // //     RadioListTile<Gender>(
            // //       title: Text('Male'),
            // //       value: Gender.male,
            // //       groupValue: _gender,
            // //       onChanged: (Gender? value) {
            // //         // setState(() {
            // //         //   _gender = value;
            // //         // });
            // //       },
            // //     ),
            // //     RadioListTile<Gender>(
            // //       title: Text('Female'),
            // //       value: Gender.female,
            // //       groupValue: _gender,
            // //       onChanged: (Gender? value) {
            // //         // setState(() {
            // //         //   _gender = value;
            // //         // });
            // //       },
            // //     ),
            // //     RadioListTile<Gender>(
            // //       title: Text('Other'),
            // //       value: Gender.other,
            // //       groupValue: _gender,
            // //       onChanged: (Gender? value) {
            // //         // setState(() {
            // //         //   _gender = value;
            // //         // });
            // //       },
            // //     ),
            // //   ],
            // // ),
            // // Padding(
            // //   padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
            // //   child: TextField(
            // //     controller: controller.empFinder,
            // //     // autofocus: true,
            // //     style: TextStyle(color: Colors.grey.shade900, fontSize: 20),
            // //     decoration: InputDecoration(
            // //         filled: true,
            // //         fillColor: Colors.grey.withOpacity(.2),
            // //         enabledBorder: OutlineInputBorder(
            // //             borderSide: BorderSide(
            // //               color: Colors.grey.shade100,
            // //             ),
            // //             borderRadius: BorderRadius.circular(20)),
            // //         border: OutlineInputBorder(
            // //             borderRadius: BorderRadius.circular(20),
            // //             borderSide: BorderSide(color: Colors.grey.shade100)),
            // //         prefixIcon: Icon(Icons.search),
            // //         // suffixIcon: Icon(Icons.visibility_off),
            // //         hintText: 'Date of Birth',
            // //         hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
            // //   ),
            // // ),
            // ----------- Bank Name ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Bank Name",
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
                    prefixIcon: Icon(Icons.account_balance),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'SBI',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // // ----------- LOCAL ADDRESS ---------------
            // Padding(
            //   padding: const EdgeInsets.only(left: 20.0, top: 10),
            //   child: Align(
            //     alignment: Alignment.centerLeft,
            //     child: Text(
            //       "Local Address",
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
            //         prefixIcon: Icon(Icons.location_on),
            //         // suffixIcon: Icon(Icons.visibility_off),
            //         hintText: 'Local Address',
            //         hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
            //   ),
            // ),
            // // ----------- PERMANENT ADDRESS ---------------
            // Padding(
            //   padding: const EdgeInsets.only(left: 20.0, top: 10),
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
            //         prefixIcon: Icon(Icons.location_on),
            //         // suffixIcon: Icon(Icons.visibility_off),
            //         hintText: 'Permanent Address',
            //         hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
            //   ),
            // ),
            // //----------- SUBMIT BUTTON ---------------
            // PrimaryTextButton(
            //       text: "SUBMIT ",
            //       voidCallback: () {
            //         personalLoanController.submitMoreBacicDetailPL();
            //       },
            //     ),
            Padding(
              padding:
                  const EdgeInsets.only(top: 20.0, left: 18.0, right: 18.0),
              child: ElevatedButton(
                onPressed: () {
                  // Get.to(() => AddEmployeeView3());
                  // submit button onPressed function
                  global.showSnackBar(
                    "Employee Added",
                    "New Employee Added to Company",
                    duration: Duration(seconds: 2),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  backgroundColor: Colors.indigoAccent,
                  // onPrimary: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text('Next'),
              ),
            ),
          ],
        );
      }),
    );
  }
}
