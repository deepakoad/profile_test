class UserModel {
  String fullName;
  String email;
  String username;
  String password;
  String address;
  String pincode;

  UserModel({
    required this.fullName,
    required this.email,
    required this.username,
    required this.password,
    required this.address,
    required this.pincode,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'email': email,
        'username': username,
        'password': password,
        'address': address,
        'pincode': pincode,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        fullName: json['fullName'] ?? '',
        email: json['email'] ?? '',
        username: json['username'] ?? '',
        password: json['password'] ?? '',
        address: json['address'] ?? '',
        pincode: json['pincode'] ?? '',
      );
}
