import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/study_goals/studygoals_creation.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

class StudygoalsOverview extends StatelessWidget{
  StudygoalsOverview ({super.key});
    

  @override
  Widget build(BuildContext context) {
    final studygoalsData = Provider.of<StudygoalsProvider>(context);
    for (var i in studygoalsData.StdygoalsList){
      localStorage.setItem("Study goal ${i} title", i.title);
      localStorage.setItem("Study goal${i} description", i.description);
      localStorage.setItem("Study goals ${i} date", i.date);
      localStorage.setItem("Study goals ${i} percentage", i.percentage);


    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Study Goals Overview"),
        ),
      body: Column(
        children: [Expanded(
        child: ListView.builder(
          itemCount:localStorage.length,
          itemBuilder: (context, index) {
            String? studygoaltitle = localStorage.getItem("Study goal ${index} title");
            String? studygoaldescription = localStorage.getItem("Study goal ${index} description");
            String? studygoaldate = localStorage.getItem("Study goal ${index} date");
            String? studygoalspercentage = localStorage.getItem("Study goal ${index} percentage");
            return ListTile(
              title: Text(studygoaltitle!),
              subtitle: TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => StudygoalsSelection(description: studygoaldescription!, percentage: studygoalspercentage!, index: index, date: studygoaldate!, studytitle: studygoaltitle)));
              }, child: Text("Read More")),
              
            );
            
          },
          
        )
        ),
        ElevatedButton(
          onPressed: (){
            Navigator.push(context,  MaterialPageRoute(builder: (context) => StudygoalsCreation()));
          },
          child: Text("Create a Study goal"),
          style: ElevatedButton.styleFrom( backgroundColor: Color.fromARGB(246, 208, 224, 255),),
          ),
          
          SizedBox(width:20 ,height:30 ,),

        ]
            
          
      ),
      
      );

  }
}