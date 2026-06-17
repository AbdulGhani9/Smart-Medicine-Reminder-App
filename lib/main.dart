import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';
import 'package:smart_medicine_reminder/controllers/medicine_controller.dart';
import 'package:smart_medicine_reminder/controllers/notification_controller.dart';
import 'package:smart_medicine_reminder/firebase_options.dart';
import 'package:smart_medicine_reminder/services/notification_service.dart';
import 'package:smart_medicine_reminder/views/splash/splash_screen.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  
  tzData.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Asia/Karachi'));

  
  final notificationService = NotificationService();
  await notificationService.init();
  Get.put(notificationService);

  Get.put(NotificationController());
  Get.put(AuthController());
  Get.put(MedicineController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Medicine Reminder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SplashScreen(),
    );
  }
}