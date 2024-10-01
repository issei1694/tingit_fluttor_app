import 'dart:convert';

// To parse this JSON data, do
//
//     final samplePosts = samplePostsFromJson(jsonString);

SamplePosts samplePostsFromJson(String str) => SamplePosts.fromJson(json.decode(str));

String samplePostsToJson(SamplePosts data) => json.encode(data.toJson());

class SamplePosts {
  List<Datum> data;

  SamplePosts({
    required this.data,
  });

  factory SamplePosts.fromJson(Map<String, dynamic> json) => SamplePosts(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  String? postBody; // Post content
  int? userId;
  String? userName; // Username
  String? userAvatar; // User's avatar
  Visibility? visibility; // Post visibility: public/private
  int reactionCount; // Number of reactions
  DateTime createdAt; // Post created time
  bool postSaved;

  // Ensure only essential fields needed for display are included here
  Datum({
    required this.id,
    this.postBody,
    this.userId,
    this.userName,
    this.userAvatar,
    this.visibility,
    required this.reactionCount,
    required this.createdAt,
    required this.postSaved,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    postBody: json["postBody"],
    userId: json["userId"],
    userName: json["userName"],
    userAvatar: json["userAvatar"],
    visibility: visibilityValues.map[json["visibility"]],
    reactionCount: json["reactionCount"],
    createdAt: DateTime.parse(json["created_at"]),
    postSaved: json["postSaved"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "postBody": postBody,
    "userId": userId,
    "userName": userName,
    "userAvatar": userAvatar,
    "visibility": visibilityValues.reverse[visibility],
    "reactionCount": reactionCount,
    "created_at": createdAt.toIso8601String(),
    "postSaved": postSaved,
  };
}

enum Visibility { public, private }

final visibilityValues = EnumValues({
  "private": Visibility.private,
  "public": Visibility.public,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map) {
    reverseMap = map.map((k, v) => MapEntry(v, k));
  }

  Map<T, String> get reverse => reverseMap;
}
