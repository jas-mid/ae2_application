import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';


class StudyGoalsSelection extends StatefulWidget{
StudyGoalsSelection({super.key, required this.description, required this.percentage, required this.index, required this.date, required this.studytitle});
  final String description;
  String percentage;
  final String date;
  final int index;
  final String studytitle;

@override
  State<StudyGoalsSelection> createState() => StudygoalsState(description: description,percentage: percentage,date: date, index: index, studytitle: studytitle);
  
}

class StudygoalsState extends State<StudyGoalsSelection>
{
  StudygoalsState({required this.description, required this.percentage, required this.index, required this.date, required this.studytitle});
  final String description;
  String percentage;
  final String date;
  final int index;
  final String studytitle;
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(title: Text(studytitle)),
      body: Column(
        children: [
          Container(
            alignment: Alignment.center,
            height: 40,
            child: Text(description),
            color: Color.fromARGB(246, 208, 224, 255),),
          SizedBox(width: 30, height: 40),
          Text("Due Date:"),
          Text(date),
          SizedBox(width: 30, height: 40),
          Slider(
            value: double.parse(percentage), 
            min: 0.0,
            max: 100.0,
            onChanged: ((value) {
              setState((){
              percentage = value.toDouble().toString();
              localStorage.setItem("Study goals ${index} percentage", percentage);
            },
            );
  }
  )
          ),
          Text(percentage)
        ],

      )
      );
  
}
}