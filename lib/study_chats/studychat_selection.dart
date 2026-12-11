import 'package:ae2_application/study_chats/study_groupchats.dart';
import 'package:flutter/material.dart';
import 'package:ae2_application/data_handling/study_chats_data.dart';
import 'package:ae2_application/models/study_chat.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:provider/provider.dart';

class StudychatSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //Pulling user data.
    final user = context.watch<UserProvider>().user!;
    return Scaffold(
      appBar: AppBar(title: Text("Chats")),
      body: StreamBuilder<List<StudyChat>>(
        stream: streamChatsFor(user),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text("Couldn't load chats: ${snapshot.error}"),
            );
          }
          //Loading indicator if no errors occur.
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final chats = snapshot.data!;
          if (chats.isEmpty) {
            //Message shown if there are no chats.
            return const Center(child: Text('No chats here yet.'));
          }
          //Visuals for the chat choices.
          return ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chat = chats[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 25,
                ),
                child: FilledButton.icon(
                  onPressed: () {
                    //When pressed, you are taken to the corresponding chat.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StudyChats(chat: chat),
                      ),
                    );
                  },
                  //Chat selection button visuals.
                  label: Text(chat.chatName),
                  icon: Icon(Icons.chat_bubble),
                  style: TextButton.styleFrom(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
