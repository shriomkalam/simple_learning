// To parse this JSON data, do
//
//     final viewSubCategory = viewSubCategoryFromJson(jsonString);

import 'dart:convert';

class ViewSubCategory {
  ViewSubCategory({
    this.message,
    this.data,
  });

  String? message;
  Data? data;

  factory ViewSubCategory.fromRawJson(String str) =>
      ViewSubCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ViewSubCategory.fromJson(Map<String, dynamic> json) =>
      ViewSubCategory(
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data!.toJson(),
      };
}

class Data {
  Data({
    this.record,
  });

  List<Record>? record;

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        record:
            List<Record>.from(json["record"].map((x) => Record.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "record": List<dynamic>.from(record!.map((x) => x.toJson())),
      };
}

class Record {
  Record({
    this.id,
    this.userId,
    this.name,
    this.keywords,
    this.styles,
    this.rootId,
  });

  String? id;
  String? userId;
  String? name;
  List<String>? keywords;
  List<Style>? styles;
  String? rootId;

  factory Record.fromRawJson(String str) => Record.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Record.fromJson(Map<String, dynamic> json) => Record(
        id: json["_id"],
        userId: json["userId"],
        name: json["name"],
        keywords: List<String>.from(json["keywords"].map((x) => x)),
        styles: List<Style>.from(json["styles"].map((x) => Style.fromJson(x))),
        rootId: json["rootId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "name": name,
        "keywords": List<dynamic>.from(keywords!.map((x) => x)),
        "styles": List<dynamic>.from(styles!.map((x) => x.toJson())),
        "rootId": rootId,
      };
}

class Style {
  Style({
    this.key,
    this.value,
    this.id,
  });

  String? key;
  String? value;
  String? id;

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        key: json["key"],
        value: json["value"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "key": key,
        "value": value,
        "_id": id,
      };
}
