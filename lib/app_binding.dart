import 'package:get/get.dart';
import './services/api_service.dart';
import './services/storage_service.dart';
import './controllers/auth_controller.dart';
import './controllers/customer_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Initialize Services
    Get.lazyPut(() => StorageService().init(), fenix: true);
    Get.lazyPut(() => ApiService(), fenix: true);
    
    // Initialize Controllers
    Get.lazyPut(() => AuthController(), fenix: true);
    Get.lazyPut(() => CustomerController(), fenix: true);
  }
}