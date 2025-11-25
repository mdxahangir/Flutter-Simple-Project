// customer_controller.dart
import 'package:get/get.dart';
import 'package:invoice_app/controllers/auth_controller.dart';
import '../services/api_service.dart';
import '../models/customer_model.dart';

class CustomerController extends GetxController {
  final ApiService _apiService = Get.find();

  final RxList<CustomerModel> customers = <CustomerModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;

  final int pageSize = 20;
  int currentPage = 1;
  int totalPages = 1;
  bool hasMore = true;

  @override
  void onInit() {
    loadCustomers();
    super.onInit();
  }

  Future<void> loadCustomers({bool loadMore = false}) async {
    try {
      if (loadMore) {
        isLoadingMore.value = true;
      } else {
        isLoading.value = true;
        currentPage = 1;
        hasMore = true;
      }

      errorMessage.value = '';

      final response = await _apiService.getCustomerList(
        searchQuery: searchQuery.value,
        pageNo: currentPage,
        pageSize: pageSize,
        sortBy: 'Balance',
      );

      if (!loadMore) {
        customers.clear();
      }

      customers.addAll(response.customers);
      currentPage = response.currentPage;
      totalPages = response.totalPages;
      hasMore = response.hasNext;

      if (loadMore) {
        isLoadingMore.value = false;
      } else {
        isLoading.value = false;
      }
    } catch (e) {
      if (loadMore) {
        isLoadingMore.value = false;
      } else {
        isLoading.value = false;
      }
      errorMessage.value = e.toString();
      
      if (e.toString().contains('Authentication failed')) {
        Get.find<AuthController>().logout();
      }
    }
  }

  Future<void> refreshCustomers() async {
    await loadCustomers(loadMore: false);
  }

  Future<void> loadMoreCustomers() async {
    if (!isLoadingMore.value && hasMore) {
      currentPage++;
      await loadCustomers(loadMore: true);
    }
  }

  void searchCustomers(String query) {
    searchQuery.value = query;
    debounce(
      searchQuery,
      (_) => loadCustomers(),
      time: const Duration(milliseconds: 500),
    );
  }

  void clearError() {
    errorMessage.value = '';
  }

  // Debug method to check image paths
  void debugImagePaths() {
    print('📸 === IMAGE PATHS DEBUG ===');
    for (var customer in customers) {
      final hasImage = customer.imagePath != null && 
                      customer.imagePath!.isNotEmpty && 
                      customer.imagePath != 'null';
      
      print('👤 ${customer.name}');
      print('   - ImagePath: "${customer.imagePath}"');
      print('   - Has Image: $hasImage');
      if (hasImage) {
        print('   - URL: ${customer.imageUrl}');
      }
      print('---');
    }
    print('📸 === END DEBUG ===');
  }
}