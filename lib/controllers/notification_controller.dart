import 'package:get/get.dart';
import 'package:smart_medicine_reminder/services/notification_service.dart';

class NotificationController extends GetxController {
  final NotificationService _notificationService =
      Get.find<NotificationService>();

  var isInitialized = true.obs;

  
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    try {
      await _notificationService.scheduleNotification(
        id: id,
        title: title,
        body: body,
        scheduledTime: scheduledTime,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to schedule notification");
    }
  }

  
  Future<void> cancelNotification(int id) async {
    try {
      await _notificationService.cancelNotification(id);
    } catch (e) {
      Get.snackbar("Error", "Failed to cancel notification");
    }
  }

  
  Future<void> cancelAllNotifications() async {
    try {
      await _notificationService.cancelAllNotifications();
    } catch (e) {
      Get.snackbar("Error", "Failed to cancel all notifications");
    }
  }
}