import 'package:flutter/material.dart';
import 'package:ae2_application/deadline_creator_page.dart';

class DeadlineManagementPage extends StatelessWidget{

  const DeadlineManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Deadlines"),),
      body: Column(
        children: [
          ListView.separated(
          itemBuilder: itemBuilder, 
          separatorBuilder: separatorBuilder, itemCount: itemCount
          ),
          TextButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => DeadlineCreatorPage()));
            }, 
            child: Text("Create New Deadline")
            )
        ],
      ),
    );
  }
}