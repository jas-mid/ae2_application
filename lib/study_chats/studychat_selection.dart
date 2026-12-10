import 'package:ae2_application/study_chats/study_groupchats.dart';
import 'package:flutter/material.dart';

class StudychatSelection extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chats")),
      body:Center(
        child: Column(
          children: [
            FilledButton.icon(
        onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudyChats()),
                  );
      }, 
        label: Text("Chat 2"),
        icon:Icon(Icons.chat_bubble),
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20)
          ),
          backgroundColor: Color.fromARGB(246, 208, 224, 255),
          textStyle: TextStyle(
            color: Color.fromARGB(246, 0, 0, 0)
          ),
          
        ),
        
        
        ),
        FilledButton.icon(
        onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudyChats()),
                  );
      }, 
        label: Text("Chat 3"),
        icon:Icon(Icons.chat_bubble),
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20)
          ),
          backgroundColor: Color.fromARGB(246, 208, 224, 255),
          textStyle: TextStyle(
            color: Color.fromARGB(246, 0, 0, 0)
          ),
          
        ),
        
        
        )
          ],
      
      ),
    ),
    );
  }
}