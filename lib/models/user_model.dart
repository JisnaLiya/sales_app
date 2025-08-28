class UserModel {
final String id;
final String username;
final String token;


UserModel({required this.id, required this.username, required this.token});


factory UserModel.fromLoginResponse(Map<String, dynamic> json) {
final token = json['access'] ?? json['token'] ?? '';
final userId = (json['user_id'] ?? json['UserID'] ?? '').toString();
final username = (json['username'] ?? json['Username'] ?? '').toString();
return UserModel(id: userId, username: username, token: token);
}
}