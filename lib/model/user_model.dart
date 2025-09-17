class UserModel {
  final String firstName;
  final String lastName;
  final String email;
  final String password;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['user_fname'] ?? '',
      lastName: json['user_lname'] ?? '',
      email: json['user_email'] ?? '',
      password: json['user_password'] ?? '',
    );
  }

  Map<String, String> toJson() => {
    'user_email': email,
    'user_password': password,
    'user_fname': firstName,
    'user_lname': lastName,
  };
}
