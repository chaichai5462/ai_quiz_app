class UserModel {
  String uid;
  String role;

  UserModel({required this.uid, required this.role});

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'role': role,
    };
  }
}