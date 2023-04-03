// To parse this JSON data, do
//
//     final employee = employeeFromJson(jsonString);

import 'dart:convert';

class Employee {
  Employee({
    required this.eid,
    required this.ename,
    required this.dob,
    required this.department,
    required this.designation,
    required this.image,
    required this.exp,
    required this.active,
  });

  String eid;
  String ename;
  String dob;
  String department;
  String designation;
  String image;
  String exp;
  bool active;

  factory Employee.fromRawJson(String str) =>
      Employee.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
        eid: json["eid"],
        ename: json["ename"],
        dob: json["dob"],
        department: json["department"],
        designation: json["designation"],
        image: json["image"],
        exp: json["exp"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "eid": eid,
        "ename": ename,
        "dob": dob,
        "department": department,
        "designation": designation,
        "image": image,
        "exp": exp,
        "active": active,
      };
}
