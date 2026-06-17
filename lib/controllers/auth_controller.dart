import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_medicine_reminder/controllers/medicine_controller.dart';
import 'package:smart_medicine_reminder/services/notification_service.dart';
import 'package:smart_medicine_reminder/views/auth/login_screen.dart';
import 'package:smart_medicine_reminder/views/home/mainscreen.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  var isLoading = false.obs;

  String? get currentUserEmail => FirebaseAuth.instance.currentUser?.email;
  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  Future<void> signup(String email, String password, String name) async {
    try {
      isLoading.value = true;
      await _authService.signup(email, password);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userName_$currentUserId', name);

      final medicineController = Get.find<MedicineController>();
      await medicineController.resetData();

      Get.offAll(() => const MainScreen());
    } catch (e) {
      Get.snackbar("Signup Failed", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      await _authService.login(email, password);

      final medicineController = Get.find<MedicineController>();
      await medicineController.resetData();

      
      await medicineController.rescheduleAllNotifications();

      Get.offAll(() => const MainScreen());
    } catch (e) {
      Get.snackbar("Login Failed", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
   
      final notificationService = Get.find<NotificationService>();
      await notificationService.cancelAllNotifications();

      final medicineController = Get.find<MedicineController>();
      medicineController.clearData();

      await _authService.logout();

      Get.offAll(() => const LoginScreen());
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}