import 'package:ecommerce_flutter/src/domain/models/Role.dart';

class User {
  final String email;
  final int id;
  final String image;
  final String lastname;
  final String name;
  final dynamic notificationToken;
  final String phone;
  final List<Role> roles;

  User({
    required this.email,
    required this.id,
    required this.image,
    required this.lastname,
    required this.name,
    required this.notificationToken,
    required this.phone,
    required this.roles,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    email: json["email"],
    id: json["id"],
    image: json["image"],
    lastname: json["lastname"],
    name: json["name"],
    notificationToken: json["notification_token"],
    phone: json["phone"],
    roles: List<Role>.from(json["roles"].map((x) => Role.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "id": id,
    "image": image,
    "lastname": lastname,
    "name": name,
    "notification_token": notificationToken,
    "phone": phone,
    "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
  };
}
