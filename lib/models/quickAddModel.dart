// To parse this JSON data, do
//
//     final quickAdd = quickAddFromJson(jsonString);

import 'dart:convert';

class QuickAdd {
  QuickAdd({
    this.id,
    this.type,
    this.content,
    this.rootId,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  String? id;
  String? type;
  String? content;
  String? rootId;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  factory QuickAdd.fromRawJson(String str) =>
      QuickAdd.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickAdd.fromJson(Map<String, dynamic> json) => QuickAdd(
        id: json["_id"],
        type: json["type"],
        content: json["content"],
        rootId: json["rootId"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "type": type,
        "content": content,
        "rootId": rootId,
        "createdAt": createdAt!.toIso8601String(),
        "updatedAt": updatedAt!.toIso8601String(),
        "__v": v,
      };
}
