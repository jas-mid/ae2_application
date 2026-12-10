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
          SizedBox(height: 50, width: 30),
          RichText(text: TextSpan(text: "Description:",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color:Color.fromARGB(246, 208, 224, 255),
              border: Border.all(width: 1)
              
            ),
            padding: EdgeInsets.all(20),
            margin: EdgeInsetsGeometry.all(10),
            alignment: Alignment.center,
            child: RichText(text: TextSpan(text: description, style: TextStyle(color: Colors.black)),textAlign: TextAlign.center,),
            ),
          SizedBox(width: 30, height: 40),
          RichText(text: TextSpan(text:"Due Date:",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),),
          Text(date),
          SizedBox(width: 30, height: 40),
          Slider(
            value: double.parse(percentage), 
            min: 0.0,
            max: 100.0,
            onChanged: ((value) {
              setState((){
              percentage = value.toDouble().toStringAsFixed(0);
              localStorage.setItem("Study goals ${index} percentage", percentage);
            },
            );
  }
  )
          ),
          Row(
            children: [
              RichText(text: TextSpan(text:"Percentage done: ",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black ))),
              Text(percentage)
            ],
            mainAxisAlignment: MainAxisAlignment.center,
          )
        ],

      )
      );
  
}
}