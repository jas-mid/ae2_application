import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flyer_chat_text_message/flyer_chat_text_message.dart';

import 'dart:async';

import 'package:ae2_application/data_handling/firebase_handling.dart';
import 'package:ae2_application/data_handling/study_chats_data.dart';
import 'package:ae2_application/models/study_chat.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StudyChats extends StatefulWidget {
  const StudyChats({super.key, required this.chat});
  //Creating the study chat instance.
  final StudyChat chat;

  @override
  StudyChatsState createState() => StudyChatsState();
}

class StudyChatsState extends State<StudyChats> {
  final controller = InMemoryChatController();

  //Taking the stream of messages to map into strings.
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _messageSub;

  @override
  void initState() {
    super.initState();
    //Loading saved messages.
    _messageSub = messageRef(widget.chat.chatID)
        .orderBy('createdAt')
        .snapshots()
        //Loading new messages.
        .listen((snapshot) {
          for (final change in snapshot.docChanges) {
            if (change.type == DocumentChangeType.added) {
              final data = change.doc.data()!;
              controller.insertMessage(
                TextMessage(
                  id: change.doc.id,
                  authorId: data['authorID'] as String,
                  createdAt:
                      (data['createdAt'] as Timestamp?)?.toDate().toUtc() ??
                      DateTime.now().toUtc(),
                  text: data['text'] as String,
                ),
              );
            }
          }
        });
  }

  //Closing the stream and controller once they are no longer in use.
  @override
  void dispose() {
    _messageSub?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //Checking user privileges.
    final isAppAdmin = context.watch<UserProvider>().isAdmin;
    final canManage = isAppAdmin || widget.chat.isAdmin(currentUserID);
    return Scaffold(
      //Making the chat name appear in the app bar.
      appBar: AppBar(
        title: Text(widget.chat.chatName),
        actions: [
          if (canManage)
            IconButton(
              icon: const Icon(Icons.settings),
              tooltip: 'Manage Chat',
              onPressed: () {},
            ),
        ],
      ),
      body: Chat(
        builders: Builders(
          textMessageBuilder: (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) => FlyerChatTextMessage(message: message, index: index),
        ),
        theme: ChatTheme(
          colors: ChatColors.light(),
          typography: ChatTypography.standard(),
          shape: BorderRadiusGeometry.circular(10),
        ),
        currentUserId: currentUserID,
        //Linking users to their chats.
        resolveUser: (UserID id) async {
          final doc = await db.collection('users').doc(id).get();
          return User(
            id: id,
            name: doc.data()?['email'] as String? ?? 'Unknown User',
          );
        },
        chatController: controller,
        onMessageSend: (text) => sendMessage(widget.chat.chatID, text),
      ),
    );
  }
}
