class LoginResponse {
  final LoggedInUser loggedInUser;
  final String? token;

  LoginResponse({required this.loggedInUser, this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    // Try both possible keys
    final userJson = json['logedInUser'] ?? json['userData'] ?? json['user'];

    if (userJson == null) {
      throw Exception('loggedInUser is null in response');
    }

    return LoginResponse(
      loggedInUser: LoggedInUser.fromJson(userJson as Map<String, dynamic>),
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'loggedInUser': loggedInUser.toJson(), 'token': token};
  }
}

class LoggedInUser {
  final String? id;
  final String? userId;
  final String? name;
  final String? email;
  final String? mobile;
  final String? joiningDate;
  final String? userType;
  final String? status;
  final bool? deleted;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  LoggedInUser({
    this.id,
    this.userId,
    this.name,
    this.email,
    this.mobile,
    this.joiningDate,
    this.userType,
    this.status,
    this.deleted,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory LoggedInUser.fromJson(Map<String, dynamic> json) {
    return LoggedInUser(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      joiningDate: json['joiningDate'] as String?,
      userType: json['userType'] as String?,
      status: json['status'] as String?,
      deleted: json['deleted'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'name': name,
      'email': email,
      'mobile': mobile,
      'joiningDate': joiningDate,
      'userType': userType,
      'status': status,
      'deleted': deleted,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class RegisterUserParam {
  final String email;
  final String name;
  final String mobile;
  final String password;

  const RegisterUserParam({
    required this.email,
    required this.name,
    required this.mobile,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'mobile': mobile,
      'password': password,
    };
  }
}
