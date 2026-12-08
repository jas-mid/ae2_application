import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'dart:math';
import 'package:flyer_chat_text_message/flyer_chat_text_message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';






class StudyChats extends StatefulWidget {
  const StudyChats({super.key});

  @override
  StudyChatsState createState() => StudyChatsState();
}

class StudyChatsState extends State<StudyChats>{

final controller = InMemoryChatController();
void dispose(){
  controller.dispose();
  super.dispose();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Study Chats"),),
      body: Chat(
        builders: Builders(
          textMessageBuilder: (context, message, index,{
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          })=> FlyerChatTextMessage(message: message, index: index),
        ),
        theme: ChatTheme(colors: ChatColors.light(), typography: ChatTypography.standard(), shape: BorderRadiusGeometry.circular(10)),
        currentUserId: 'currentUserId', 
        resolveUser: (UserID id) async {
          return User(id: id, name: "first user");
        }, 
        chatController: controller,
        onMessageSend: (text) {
          controller.insertMessage(
            TextMessage(
              id: '${Random().nextInt(1000) + 1}', 
              authorId: 'currentUserId', 
              createdAt: DateTime.now().toUtc(),
              text: text
              ),
          );
        },
        ),
    );
  }

}