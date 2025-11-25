// customer_model.dart
import 'package:invoice_app/core/app_constants.dart';

class CustomerModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final double balance;
  final String? imagePath;
  final bool isInactive;

  CustomerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.balance,
    this.imagePath,
    required this.isInactive,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    try {
      // Map the actual API field names to our model
      return CustomerModel(
        id: json['Id'] ?? json['id'] ?? 0,
        name: json['Name'] ?? json['name'] ?? 'Unknown Customer',
        email: json['Email'] ?? json['email'] ?? '',
        phone: json['Phone'] ?? json['phone'] ?? '',
        address: json['PrimaryAddress'] ?? json['address'] ?? '',
        balance: (json['TotalDue'] ?? json['balance'] ?? 0.0).toDouble(),
        imagePath: json['ImagePath'] ?? json['imagePath'],
        isInactive: json['IsInActive'] ?? json['isInactive'] ?? false,
      );
    } catch (e) {
      print('❌ Error parsing CustomerModel: $e');
      return CustomerModel(
        id: json['Id'] ?? 0,
        name: 'Unknown Customer',
        email: '',
        phone: '',
        address: '',
        balance: 0.0,
        isInactive: false,
      );
    }
  }

  String get imageUrl {
    if (imagePath == null || imagePath!.isEmpty || imagePath == 'null') {
      return 'https://via.placeholder.com/150/CCCCCC/FFFFFF?text=No+Image';
    }
    
    // Handle full URLs
    if (imagePath!.startsWith('http')) {
      return imagePath!;
    }
    
    // Handle relative paths
    String cleanPath = imagePath!;
    
    // Remove leading slash if present
    if (cleanPath.startsWith('/')) {
      cleanPath = cleanPath.substring(1);
    }
    
    // Ensure proper URL construction
    String base = AppConstants.imageBaseUrl;
    if (base.endsWith('/')) {
      base = base.substring(0, base.length - 1);
    }
    
    return '$base/$cleanPath';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'balance': balance,
      'imagePath': imagePath,
      'isInactive': isInactive,
    };
  }
}

class CustomerResponse {
  final List<CustomerModel> customers;
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final bool hasNext;

  CustomerResponse({
    required this.customers,
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    required this.hasNext,
  });

  factory CustomerResponse.fromJson(Map<String, dynamic> json) {
    try {
      // Handle the actual API response structure
      List<dynamic> customersList = [];
      
      if (json['CustomerList'] != null) {
        customersList = json['CustomerList'] is List ? json['CustomerList'] : [];
      } else if (json['customers'] != null) {
        customersList = json['customers'] is List ? json['customers'] : [];
      } else if (json['data'] != null) {
        customersList = json['data'] is List ? json['data'] : [];
      }
      
      // Parse pagination info
      Map<String, dynamic> pageInfo = json['PageInfo'] ?? {};
      final currentPage = pageInfo['PageNo'] ?? json['currentPage'] ?? 1;
      final totalPages = pageInfo['PageCount'] ?? json['totalPages'] ?? 1;
      final totalCount = pageInfo['TotalRecordCount'] ?? json['totalCount'] ?? customersList.length;

      return CustomerResponse(
        customers: customersList.map((customer) => CustomerModel.fromJson(customer)).toList(),
        currentPage: currentPage is int ? currentPage : int.tryParse(currentPage.toString()) ?? 1,
        totalPages: totalPages is int ? totalPages : int.tryParse(totalPages.toString()) ?? 1,
        totalCount: totalCount is int ? totalCount : int.tryParse(totalCount.toString()) ?? 0,
        hasNext: currentPage < totalPages,
      );
    } catch (e) {
      print('❌ Error parsing CustomerResponse: $e');
      return CustomerResponse(
        customers: [],
        currentPage: 1,
        totalPages: 1,
        totalCount: 0,
        hasNext: false,
      );
    }
  }
}