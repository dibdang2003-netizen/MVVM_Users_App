import '../models/user_model.dart';

class UserDTO {
  static UserModel fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      website: json["website"],
    );
  }
}