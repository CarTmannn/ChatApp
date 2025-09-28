import 'dart:io';
import 'package:chatapp/app/controllers/auth_controller.dart';
import 'package:chatapp/app/utils/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Platform.isAndroid
      ? await Firebase.initializeApp(
          options: const FirebaseOptions(
          apiKey: "AIzaSyAhYejddxg-YcquACJ7sVIDzW_p9zONv_4",
          appId: "1:452446989580:android:680359fba485041b45ed29",
          messagingSenderId: "452446989580",
          projectId: "chatapp-8e574",
        ))
      : await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final authC = Get.put(AuthController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Future.delayed(Duration(seconds: 3)),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Obx(
              () => GetMaterialApp(
                debugShowCheckedModeBanner: false,
                title: "ChatApp",
                initialRoute: authC.isSkipIntro.isFalse
                    ? authC.isAuth.isFalse
                        ? Routes.LOGIN
                        : Routes.HOME
                    : Routes.INTRODUCTION,
                getPages: AppPages.routes,
              ),
            );
          }
          return FutureBuilder(
              future: authC.firstInitialized(),
              builder: (context, snapshot) => SplashScreen());
        });
  }
}
