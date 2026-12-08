import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';


class StudygoalsCreation extends StatelessWidget{


StudygoalsCreation({super.key});

  String title='';
  String description='';
  String date = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Creation"),),
      body: Center(
        child: Column(children: [
          SizedBox(width:20 ,height:30),
          Text("What title would you like for your study goal?"),
              TextField(
                decoration: const InputDecoration(
                border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  title = value;
                  
                },
              ),
              SizedBox(width:20 ,height:30),
              Text("What is the description of your study goal?"),
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  description= value;
                },
              ),
              SizedBox(width:20 ,height:30),
              Text("By when would you like to finish this?"),
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.datetime,
                onChanged: (value) {
                  description= value;
                },
              ),
              SizedBox(width:20 ,height:30),
              ElevatedButton(
                onPressed: (){
                  int index = localStorage.length;
                  localStorage.setItem("Study goal ${index} title", title);
                  localStorage.setItem("Study goal${index} description", description);
                  localStorage.setItem("Study goals ${index} date", date);
                  localStorage.setItem("Study goals ${index} percentage", "0");
                  Navigator.push(context,  MaterialPageRoute(builder: (context) => StudygoalsOverview()));
                  
                }, 
                child: Text("Submit"),
                style: ElevatedButton.styleFrom(
                fixedSize: Size(100, 50),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
                )
              )
        ]
        )
      )
    );
}
      
}
