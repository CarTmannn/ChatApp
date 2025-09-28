import 'package:chatapp/app/controllers/auth_controller.dart';
import 'package:chatapp/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  ProfileView({Key? key}) : super(key: key);

  final authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFe9debd),
      appBar: AppBar(
        elevation: 10,
        shape: Border(bottom: BorderSide(color: Colors.black38, width: 1)),
        backgroundColor: Color(0xFFe63d28),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back,
            size: 30,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => authC.logOut(),
            icon: Icon(
              Icons.logout,
              size: 30,
              color: Colors.black,
            ),
          ),
        ],
      ),
      body: Column(children: <Widget>[
        Container(
          child: Column(children: [
            Container(
              margin: EdgeInsets.all(15),
              width: 175,
              height: 175,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(200),
                child: authC.user.value.photoUrl == null ||
                        authC.user.value.photoUrl == "noimage"
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(200),
                        child: Image.asset(
                          "assets/logo/noimage.png",
                          fit: BoxFit.cover,
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(200),
                        child: Image.network(
                          authC.user.value.photoUrl!,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),
            Obx(
              () => Text(
                "${authC.user.value.name}",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Text(
              "${authC.user.value.email!}",
              style: TextStyle(
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
          ]),
        ),
        SizedBox(
          height: 20,
        ),
        Container(
          child: Column(
            children: [
              ListTile(
                onTap: () => Get.toNamed(Routes.UPDATE_STATUS),
                leading: Icon(Icons.note_add_outlined),
                title: Text(
                  "Update Status",
                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),
                trailing: Icon(Icons.arrow_right),
              ),
              ListTile(
                onTap: () => Get.toNamed(Routes.CHANGE_PROFILE),
                leading: Icon(Icons.person),
                title: Text(
                  "Change Profile",
                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),
                trailing: Icon(Icons.arrow_right),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
