class UserModel {
  String phone;
  String password;

  UserModel({required this.phone, required this.password});

  Map<String, dynamic> toMap() {
    return {
      'phone': phone,
      'password': password,
    };
  }

  factory UserModel.fromMap(Map<dynamic, dynamic> map) {
    return UserModel(
      phone: map['phone'] ?? '',
      password: map['password'] ?? '',
    );
  }
}
