// user_model.dart
class UserModel {
  final String token;
  final String userName;
  final String email;
  final int comId;

  UserModel({
    required this.token,
    required this.userName,
    required this.email,
    required this.comId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    print('🔄 Parsing UserModel from JSON: $json');
    
    try {
      // Handle different token field names
      final token = json['token'] ?? 
                   json['Token'] ?? 
                   json['access_token'] ?? 
                   json['accessToken'] ?? 
                   '';
      
      // Handle different userName field names
      final userName = json['userName'] ?? 
                      json['username'] ?? 
                      json['User_Name'] ?? 
                      json['user_name'] ?? 
                      '';
      
      // Handle different email field names
      final email = json['email'] ?? 
                   json['Email'] ?? 
                   json['userEmail'] ?? 
                   '';
      
      // Handle different comId field names and types
      dynamic comIdValue = json['comId'] ?? 
                          json['ComId'] ?? 
                          json['companyId'] ?? 
                          json['companyID'] ?? 
                          1;
      
      final comId = comIdValue is int ? comIdValue : int.tryParse(comIdValue.toString()) ?? 1;
      
      print('✅ Parsed User - Token: $token, UserName: $userName, Email: $email, ComId: $comId');
      
      return UserModel(
        token: token,
        userName: userName,
        email: email,
        comId: comId,
      );
    } catch (e) {
      print('❌ Error parsing UserModel: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userName': userName,
      'email': email,
      'comId': comId,
    };
  }

  bool get isValid => token.isNotEmpty;
}