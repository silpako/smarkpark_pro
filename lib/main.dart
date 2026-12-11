import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarkpark_pro/controller/booking_controller.dart';
import 'package:smarkpark_pro/controller/customer_controller.dart';
import 'package:smarkpark_pro/controller/homepage_controller.dart';
import 'package:smarkpark_pro/controller/parking_controller.dart';
import 'package:smarkpark_pro/controller/splash_controller.dart';
import 'package:smarkpark_pro/view/splash.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBuVo_VviNdd9l07vV8Hm5TgTvshlz-C-M",
      appId: "1:222670100529:android:d115f8a8c15de74baddd10",
      messagingSenderId: "222670100529",
      projectId: "parkingsystem-c415d",
    ),
  );
  User? user = FirebaseAuth.instance.currentUser;
  Get.put(SplashController());
  Get.put(BookingController());
  Get.put(ParkingController());
  Get.put(CustomerController());
  Get.put(HomepageController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ParkNet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
