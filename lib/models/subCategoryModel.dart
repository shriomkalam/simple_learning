// To parse this JSON data, do
//
//     final subCategory = subCategoryFromJson(jsonString);

import 'dart:convert';

class SubCategory {
  SubCategory({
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

  factory SubCategory.fromRawJson(String str) =>
      SubCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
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
