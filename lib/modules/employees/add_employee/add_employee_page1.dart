import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:staffin/app/modules/baseroute/BaseRoute.dart';
// import 'package:image_picker/image_picker.dart';
import '../../baseroute/BaseRoute.dart';
import '../employee_controller.dart';
import 'add_employee_page2.dart';
import 'package:intl/intl.dart';
import '../../../global.dart' as global;

enum Gender { male, female, other }

class AddEmployeeView extends BaseRoute {
  Gender _gender = Gender.male;

  // final ImagePicker _picker = ImagePicker();
  File? image;

  // ------ Pick Date start

  // ------ Date pick end

  // pickImage(ImageSource source) async {
  //   XFile? xFileImage = await _picker.pickImage(source: source);
  //   if (xFileImage != null) {
  //     image = File(xFileImage.path);
  //     // setState(() {});
  //     print("# # # # # # # # # Image: $image # # # # # # # # # ");
  //     if (source == ImageSource.gallery) {
  //       Get.back();
  //     }

  //     global.showSnackBar("Image Path", image.toString(),
  //         duration: Duration(seconds: 3));
  //   }
  // }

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
            'Add Employee',
            style: TextStyle(color: Colors.black, fontSize: 23),
          ),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<EmployeeController>(builder: (controller) {
        return ListView(
          physics: BouncingScrollPhysics(),
          children: [
            // ----------- Image Picker ---------------
            InkWell(
              onTap: () {
                Get.defaultDialog(
                  title: "Choose option",
                  middleText: "to pick image",
                  textCancel: "Camera",
                  // onCancel: () => pickImage(ImageSource.camera),
                  textConfirm: "Gallery",
                  // onConfirm: () => pickImage(ImageSource.gallery),
                  backgroundColor: Colors.transparent.withOpacity(0.01),
                  titleStyle: TextStyle(color: Colors.white),
                  middleTextStyle: TextStyle(color: Colors.white),
                );
                // pickImage(ImageSource.camera);
              },
              child: Center(
                child: Image.asset(
                  'assets/images/image_picker.png',
                  width:
                      200, // set the width of the image as per your requirement
                  height:
                      200, // set the height of the image as per your requirement
                ),
              ),
            ),
            // ----------- FULL NAME ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 7),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Full Name",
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
                    prefixIcon: Icon(Icons.person),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'David Smith',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- FATHERS NAME ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Father Name",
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
                    prefixIcon: Icon(Icons.person),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Will Smith',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- DOB ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Birth Date",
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
                    // prefixIcon: Icon(Icons.date_range),
                    suffixIcon: Icon(Icons.date_range),
                    hintText: 'DD/MM/YYYY',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- MALE/FEMALE ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Gender",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Wrap(
              direction: Axis.horizontal,
              children: <Widget>[
                RadioListTile<Gender>(
                  title: Text('Male'),
                  value: Gender.male,
                  groupValue: _gender,
                  onChanged: (Gender? value) {
                    // setState(() {
                    //   _gender = value;
                    // });
                  },
                ),
                RadioListTile<Gender>(
                  title: Text('Female'),
                  value: Gender.female,
                  groupValue: _gender,
                  onChanged: (Gender? value) {
                    // setState(() {
                    //   _gender = value;
                    // });
                  },
                ),
                RadioListTile<Gender>(
                  title: Text('Other'),
                  value: Gender.other,
                  groupValue: _gender,
                  onChanged: (Gender? value) {
                    // setState(() {
                    //   _gender = value;
                    // });
                  },
                ),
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
            // ----------- MOBILE NUMBER ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Mobile Number",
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
                    prefixIcon: Icon(Icons.call),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: '+919876543210',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- LOCAL ADDRESS ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Local Address",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.streetAddress,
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
                    prefixIcon: Icon(Icons.location_on),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Local Address',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ),
            // ----------- PERMANENT ADDRESS ---------------
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Permanent Address",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
              child: TextField(
                controller: controller.empFinder,
                // autofocus: true,
                keyboardType: TextInputType.streetAddress,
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
                    prefixIcon: Icon(Icons.location_on),
                    // suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Permanent Address',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15)),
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
                  Get.to(() => AddEmployeeView2());
                  // submit button onPressed function
                  // Get.to(() => AddEmployeeView2());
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
