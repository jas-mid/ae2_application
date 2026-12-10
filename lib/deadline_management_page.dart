import 'package:ae2_application/calendar_page.dart';
import 'package:flutter/material.dart';
import 'package:ae2_application/deadline_creator_page.dart';

class DeadlineManagementPage extends StatelessWidget{

  const DeadlineManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Deadlines"),),
      //creates the title for this section of the application
      body: Column(
        children: [
          ListView.separated(
            //creates list of all the events that only admin can see
          itemBuilder: itemBuilder, 
          separatorBuilder: separatorBuilder, 
          itemCount: controller.calendarData.dayEvents.length
          ),
          TextButton(
            //creates button to take admins to page where they can create deadlines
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