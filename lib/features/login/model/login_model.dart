class LoginModel {
  final int? statusCode;
  final LoginData? data;
  final String? message;

  const LoginModel({this.statusCode, this.data, this.message});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    final responseData = json['data'];
    return LoginModel(
      statusCode: json['status_code'] is num
          ? (json['status_code'] as num).toInt()
          : null,
      data: responseData is Map<String, dynamic>
          ? LoginData.fromJson(responseData)
          : null,
      message: json['message'] is String ? json['message'] as String : null,
    );
  }
}

class LoginData {
  final String? token;
  final LoginUser? user;

  const LoginData({this.token, this.user});

  factory LoginData.fromJson(Map<String, dynamic> json) {
    final userData = json['user'];
    return LoginData(
      token: json['token'] is String ? json['token'] as String : null,
      user: userData is Map<String, dynamic>
          ? LoginUser.fromJson(userData)
          : null,
    );
  }
}

class LoginUser {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? image;

  const LoginUser({this.id, this.name, this.email, this.phone, this.image});

  factory LoginUser.fromJson(Map<String, dynamic> json) {
    return LoginUser(
      id: json['id'] is num ? (json['id'] as num).toInt() : null,
      name: json['name'] is String ? json['name'] as String : null,
      email: json['email'] is String ? json['email'] as String : null,
      phone: json['phone'] is String ? json['phone'] as String : null,
      image: json['image'] is String ? json['image'] as String : null,
    );
  }
}
