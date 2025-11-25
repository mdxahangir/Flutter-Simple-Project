// api_service.dart
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../core/app_constants.dart';
import '../models/user_model.dart';
import '../models/customer_model.dart';

class ApiService extends GetxService {
  static ApiService get to => Get.find();

  final String baseUrl = AppConstants.baseUrl;
  String? _authToken;

  set authToken(String? token) {
    _authToken = token;
  }

  Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
    };
    
    if (_authToken != null && _authToken!.isNotEmpty) {
      headers['Authorization'] = 'Bearer $_authToken';
    }
    
    return headers;
  }

  Future<UserModel> login({
    required String userName,
    required String password,
    required int comId,
  }) async {
    try {
      final url = Uri.parse('$baseUrl${AppConstants.loginEndpoint}?UserName=$userName&Password=$password&ComId=$comId');
      
      print('🔐 Login URL: $url');
      
      final response = await http.get(
        url,
        headers: _headers,
      );

      print('📥 Response Status: ${response.statusCode}');
      print('📥 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        
        // Debug: Print complete response
        print('🔍 Complete Response: $responseData');
        
        // Check if token exists in response (main success indicator)
        if (responseData['Token'] != null || responseData['token'] != null) {
          
          print('✅ Login successful - Token found');
          
          final user = UserModel.fromJson(responseData); // Use direct response
          _authToken = user.token;
          
          print('👤 User created: ${user.userName}');
          print('🔑 Token set: ${user.token}');
          return user;
        } else {
          // If no token but has other success indicators
          if (responseData['UserId'] != null || responseData['UserName'] != null) {
            print('⚠️ No token but user data found, creating user...');
            final user = UserModel.fromJson(responseData);
            _authToken = user.token;
            return user;
          } else {
            throw Exception(responseData['message'] ?? responseData['Message'] ?? 'Login failed - No token received');
          }
        }
      } else {
        throw Exception('Server error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('❌ Login error: $e');
      throw Exception('Login failed: ${e.toString()}');
    }
  }
Future<CustomerResponse> getCustomerList({
  String searchQuery = '',
  int pageNo = 1,
  int pageSize = 20,
  String sortBy = 'Balance',
}) async {
  try {
    final url = Uri.parse(
      '${baseUrl}${AppConstants.customerListEndpoint}?'
      'searchquery=$searchQuery&'
      'pageNo=$pageNo&'
      'pageSize=$pageSize&'
      'SortyBy=$sortBy'
    );

    print('📋 Customer List URL: $url');

    final response = await http.get(
      url,
      headers: _headers,
    );

    print('📥 Customer Response Status: ${response.statusCode}');

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);
      
      print('🔍 Customer Response Keys: ${responseData.keys}');
      
      // Check for success indicators in your actual API
      if (responseData['Success'] == 1 || 
          responseData['error'] == false ||
          responseData['CustomerList'] != null) {
        
        print('✅ Customer API call successful');
        return CustomerResponse.fromJson(responseData);
      } else {
        throw Exception(responseData['message'] ?? responseData['Message'] ?? 'Failed to fetch customers');
      }
    } else if (response.statusCode == 401) {
      throw Exception('Authentication failed. Please login again.');
    } else {
      throw Exception('Server error: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Customer list error: $e');
    throw Exception('Failed to load customers: ${e.toString()}');
  }
}
}