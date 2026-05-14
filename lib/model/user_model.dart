class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final int age;
  final String imageUrl;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.age,
    required this.imageUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json["uid"] ?? "",
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      age: json["age"] ?? 0,
      imageUrl: json["imageUrl"] ?? "",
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
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    int? age,
    String? imageUrl,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      age: age ?? this.age,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}