
import 'package:hive/hive.dart';
part 'user_model.g.dart';

@HiveType(typeId: 1)
class UserModel extends HiveObject {

  @HiveField(0)
  final String uid;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final String phone;

  @HiveField(4)
  final int age;

  @HiveField(5)
  final String imageUrl;

  @HiveField(6)
  final String imageType;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.age,
    required this.imageUrl,
    this.imageType = "network",
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json["uid"] ?? "",
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      age: json["age"] ?? 0,
      imageUrl: json["imageUrl"] ?? "",
      imageType: json["imageType"] ?? "network",

    );
  }

  Map<String, dynamic> toJson() {
    return {
      "uid": uid,
      "name": name,
      "email": email,
      "phone": phone,
      "age": age,
      "imageUrl": imageUrl,
      "imageType": imageType,
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    int? age,
    String? imageUrl,
    String? imageType,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      age: age ?? this.age,
      imageUrl: imageUrl ?? this.imageUrl,
      imageType: imageType ?? this.imageType,
    );
  }
}