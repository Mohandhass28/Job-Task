import 'dart:convert';

class HomeModel {
  String id;
  String duration = "0.0";

  HomeModel({required this.id, required this.duration});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'duration': duration,
    };
  }

  factory HomeModel.fromMap(Map<String, dynamic> map) {
    return HomeModel(
      id: map['id'] as String,
      duration: map['duration'] != null ? map['duration'] as String : "0.0",
    );
  }

  String toJson() => json.encode(toMap());

  factory HomeModel.fromJson(String source) =>
      HomeModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
