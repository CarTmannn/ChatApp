import 'package:chatapp/app/controllers/auth_controller.dart';
import 'package:chatapp/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../controllers/search_controller.dart' as prefix;

class SearchView extends GetView<prefix.SearchController> {
  final authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(145),
          child: AppBar(
            elevation: 10,
            shape: Border(bottom: BorderSide(color: Colors.black38, width: 1)),
            backgroundColor: Color(0xFFe63d28),
            title: const Text(
              'Search',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            leading: IconButton(
                onPressed: () => Get.back(), icon: Icon(Icons.arrow_back)),
            flexibleSpace: Padding(
              padding: const EdgeInsets.fromLTRB(30, 40, 20, 20),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: TextField(
                  onChanged: (value) => controller.searchFriend(
                    value,
                    authC.user.value.email!,
                  ),
                  controller: controller.searchC,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(color: Colors.white, width: 1),
                    ),
                    hintText: "Search",
                    suffixIcon: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(50),
                        child: Icon(Icons.search)),
                  ),
                ),
              ),
            ),
          ),
        ),
        body: Obx(
          () => controller.queryAwal.length == 0
              ? Center(
                  child: Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: Lottie.asset("assets/lottie/ghost.json")),
                )
              : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: controller.queryAwal.length,
                  itemBuilder: (context, index) => ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.black26,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: controller.queryAwal[index]["photoURL"] ==
                                    "noimage" ||
                                controller.queryAwal[index]["photoURL"] == null
                            ? Image.asset(
                                "assets/logo/noimage.png",
                                fit: BoxFit.cover,
                              )
                            : Image.network(
                                controller.queryAwal[index]["photoURL"],
                                fit: BoxFit.cover,
                              ),
                      ),
                      radius: 30,
                    ),
                    title: Text(
                      "${controller.queryAwal[index]["name"]}",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "${controller.queryAwal[index]["email"]}",
                      style: TextStyle(fontSize: 15),
                    ),
                    trailing: GestureDetector(
                        onTap: () => authC.addNewConnection(
                            controller.queryAwal[index]["email"]),
                        child: Chip(label: Text("message"))),
                  ),
                ),
        ),
      ),
    );
  }
}
