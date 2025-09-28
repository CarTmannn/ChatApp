import 'package:chatapp/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:lottie/lottie.dart';
import '../controllers/introduction_controller.dart';

class IntroductionView extends GetView<IntroductionController> {
  const IntroductionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        pages: [
          PageViewModel(
            titleWidget: Text(
              "Chat with carTman",
              style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFF464B36),
                  fontWeight: FontWeight.bold),
            ),
            bodyWidget: Text(
              "Welcome to the app bitchhh! text whoever tf u want.",
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.red[900],
                  fontWeight: FontWeight.bold),
            ),
            image: ClipOval(
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 5,
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                width: 250,
                height: 250,
                child: Align(
                  alignment: Alignment.center,
                  child: Center(
                    child: Lottie.asset(
                      "assets/lottie/cartmanhedset.json",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),
          PageViewModel(
            titleWidget: Text(
              "Or u wanna kiss my ass?",
              style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFF464B36),
                  fontWeight: FontWeight.bold),
            ),
            bodyWidget: Text(
              "",
              style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFDEBE77),
                  fontWeight: FontWeight.bold),
            ),
            image: Container(
              width: MediaQuery.of(context).size.width * 0.6,
              height: MediaQuery.of(context).size.height * 0.6,
              child: Align(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Center(
                      child: Lottie.asset("assets/lottie/cartmanpistol.json"),
                    ),
                  ],
                ),
              ),
            ),
          ),
          PageViewModel(
            titleWidget: Text(
              "letzee what this app brings",
              style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFF464B36),
                  fontWeight: FontWeight.bold),
            ),
            bodyWidget: SizedBox.shrink(), // If body is empty
            image: Container(
              width: MediaQuery.of(context).size.width * 0.6,
              height: MediaQuery.of(context).size.height * 0.6,
              child: Center(
                child: Lottie.asset("assets/lottie/cartmanfy.json"),
              ),
            ),
          ),
        ],
        showSkipButton: false,
        skip: Text(
          "Skip",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        next: const Text(
          "Next",
          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black),
        ),
        done: const Text(
          "Login",
          style: TextStyle(fontWeight: FontWeight.w700, color: Colors.black),
        ),
        onDone: () => Get.offAllNamed(Routes.LOGIN),
        onSkip: () {},
      ),
    );
  }
}
