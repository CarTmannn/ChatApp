import 'dart:async';

import 'package:chatapp/app/controllers/auth_controller.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/chat_room_controller.dart';

class ChatRoomView extends GetView<ChatRoomController> {
  final authC = Get.find<AuthController>();
  final String chat_id = (Get.arguments as Map<String, dynamic>)["chat_id"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        shape: Border(
            bottom: BorderSide(
          color: Colors.black38,
        )),
        backgroundColor: Color(0xFFe63d28),
        leadingWidth: 100,
        leading: InkWell(
          borderRadius: BorderRadius.circular(100),
          onTap: () => Get.back(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 10),
              Icon(Icons.arrow_back),
              SizedBox(width: 10),
              StreamBuilder(
                stream: null,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.active) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey,
                        child: Image.asset("assets/logo/noimage.png"),
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.grey,
                      child: StreamBuilder<DocumentSnapshot<Object?>>(
                          stream: controller.streamFriendData((Get.arguments
                              as Map<String, dynamic>)["friendEmail"]),
                          builder: (context, snapFrienduser) {
                            if (snapFrienduser.connectionState ==
                                ConnectionState.active) {
                              var dataFriend = snapFrienduser.data!.data()
                                  as Map<String, dynamic>;

                              if (dataFriend["photoURL"] == "noimage") {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.asset(
                                    "assets/logo/noimage.png",
                                    fit: BoxFit.cover,
                                  ),
                                );
                              } else {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.network(
                                    dataFriend["photoURL"],
                                    fit: BoxFit.cover,
                                  ),
                                );
                              }
                            }
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: Image.asset(
                                "assets/logo/noimage.png",
                                fit: BoxFit.cover,
                              ),
                            );
                          }),
                    ),
                  );
                },
              )
            ],
          ),
        ),
        title: StreamBuilder<DocumentSnapshot<Object?>>(
            stream: controller.streamFriendData(
                (Get.arguments as Map<String, dynamic>)["friendEmail"]),
            builder: (context, snapFrienduser) {
              if (snapFrienduser.connectionState == ConnectionState.active) {
                var dataFriend =
                    snapFrienduser.data!.data() as Map<String, dynamic>;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dataFriend["name"],
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0XFFdcd7c7)),
                      ),
                      Text(
                        dataFriend["status"],
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0XFFdcd7c7)),
                      ),
                    ],
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "loading...",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0XFFdcd7c7)),
                  ),
                  Text(
                    "loading...",
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0XFFdcd7c7)),
                  ),
                ],
              );
            }),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Color(0xFFe9debd),
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: controller.streamChats(chat_id),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.active) {
                    var allData = snapshot.data!.docs;
                    Timer(
                      Duration.zero,
                      () => controller.scrollC
                          .jumpTo(controller.scrollC.position.maxScrollExtent),
                    );
                    return ListView.builder(
                      controller: controller.scrollC,
                      itemCount: allData.length,
                      itemBuilder: (context, index) {
                        if (index == 0 ||
                            allData[index]["groupTime"] !=
                                allData[index - 1]["groupTime"]) {
                          return Column(
                            children: [
                              SizedBox(height: index == 0 ? 16.0 : 8.0),
                              Text(
                                "${allData[index]["groupTime"]}",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              itemChat(
                                msg: "${allData[index]["msg"]}",
                                isSender: allData[index]["pengirim"] ==
                                    authC.user.value.email!,
                                time: "${allData[index]["time"]}",
                              ),
                            ],
                          );
                        } else {
                          return itemChat(
                            msg: "${allData[index]["msg"]}",
                            isSender: allData[index]["pengirim"] ==
                                authC.user.value.email!,
                            time: "${allData[index]["time"]}",
                          );
                        }
                      },
                    );
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    child: TextField(
                      onEditingComplete: () => controller.newChat(
                          authC.user.value.email!,
                          Get.arguments as Map<String, dynamic>,
                          controller.chatC.text),
                      controller: controller.chatC,
                      autocorrect: false,
                      cursorColor: Color(0XFF464b36),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: BorderSide(color: Colors.red)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: BorderSide(color: Colors.red)),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Material(
                  borderRadius: BorderRadius.circular(100),
                  color: Color(0XFF43b4ad),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(100),
                    onTap: () => controller.newChat(
                        authC.user.value.email!,
                        Get.arguments as Map<String, dynamic>,
                        controller.chatC.text),
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Icon(Icons.send),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class itemChat extends StatelessWidget {
  itemChat({
    Key? key,
    required this.isSender,
    required this.msg,
    required this.time,
  });

  final bool isSender;
  final String msg;
  final String time;
  //final String chatColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      child: Column(
        crossAxisAlignment:
            isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
              decoration: BoxDecoration(
                color: isSender ? Color(0XFF464b36) : Color(0XFFf87070),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                  bottomLeft:
                      isSender ? Radius.circular(15) : Radius.circular(0),
                  bottomRight:
                      isSender ? Radius.circular(0) : Radius.circular(15),
                ),
              ),
              padding: EdgeInsets.all(15),
              child: Text(
                "$msg",
                style: TextStyle(
                    color: isSender ? Color(0XFFded1b1) : Colors.black,
                    fontWeight: FontWeight.w500),
              )),
          SizedBox(
            height: 5,
          ),
          Text(DateFormat.jm().format(DateTime.parse(time)))
        ],
      ),
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
    );
  }
}
