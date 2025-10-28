class UserModel {
  int? id;
  String? username;
  String? email;
  String? firstName;
  String? lastName;
  String? gender;

  // Private constructor
  UserModel._privateConstructor();

  // Singleton instance
  static final UserModel _instance = UserModel._privateConstructor();

  // Getter to access instance
  static UserModel get instance => _instance;

  // Initialize from JSON (login response)
  void fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    gender = json['gender'];
  }

}
