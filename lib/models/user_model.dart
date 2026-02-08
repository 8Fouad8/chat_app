class UserModel {
  final String id;
  final String userName;
  final String email;
  final String profilePictureUrl;

  UserModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.profilePictureUrl,
  });
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userName': userName,
      'email': email,
      'profilePictureUrl': profilePictureUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      userName: map['userName'] ?? '',
      email: map['email'] ?? '',
      profilePictureUrl: map['profilePictureUrl'] ?? '',
    );
  }
}
