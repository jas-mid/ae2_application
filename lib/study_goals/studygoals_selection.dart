import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';


class StudyGoalsSelection extends StatefulWidget{
StudyGoalsSelection({super.key, required this.description, required this.percentage, required this.index, required this.date, required this.studytitle});
  final String description;
  String percentage;
  final String date;
  final int index;
  final String studytitle;
  //creates all the variables that are required for showing a specifc study goal

@override
  State<StudyGoalsSelection> createState() => StudygoalsState(description: description,percentage: percentage,date: date, index: index, studytitle: studytitle);
  //creates a state with all the requried inputs for the studygoalsstate class
  
}

class StudygoalsState extends State<StudyGoalsSelection>
{
  StudygoalsState({required this.description, required this.percentage, required this.index, required this.date, required this.studytitle});
  //creates all the neccessary variables for the closer look at a study goal
  final String description;
  String percentage;
  final String date;
  final int index;
  final String studytitle;
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(title: Text(studytitle)),
      //creates the title of the page for this part of the app
      body: Column(
        children: [
          SizedBox(height: 50, width: 30),
          //adds a decent amount of space between the description of the study goal and the title of it
          RichText(text: TextSpan(text: "Description:",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
          //shows the word description in bold letters before giving the study goals description
          Container(
            decoration: BoxDecoration(
              //creates a box decoration around the description
              borderRadius: BorderRadius.all(Radius.circular(10)),
              //makes the box decoration circular
              color:Color.fromARGB(246, 208, 224, 255),
              //makes the decoration have the same color as the home pages buttons
              border: Border.all(width: 1)
              //adds a border around the description
            ),
            padding: EdgeInsets.all(20),
            margin: EdgeInsetsGeometry.all(10),
            //formats the margins of the box
            alignment: Alignment.center,
            //aligns the box with the center of the screen
            child: RichText(text: TextSpan(text: description, style: TextStyle(color: Colors.black)),textAlign: TextAlign.center,),
            //shows the description of the study goal with the text being aligned at the center of the screen
            ),
          SizedBox(width: 30, height: 40),
          //adds a decent space between the due date and the description of the study goal
          RichText(text: TextSpan(text:"Due Date:",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),),
          //adds the text of due date before the actual date in bold font
          Text(date),
          //displays the date of when the study goal is supposed to be completed
          SizedBox(width: 30, height: 40),
          //creates a decent space between the slider of percentage done and the study goal completion date
          Slider(
            //creates a slider
            label: "Percentage done",
            value: double.parse(percentage),//displays the percentage that is associated with that study goal
            min: 0.0,
            //creates the min value for the slider
            max: 100.0,
            //creates the max value for the slider
            onChanged: ((value) {
              //sets the value to the new value of what the user has dragged it to 
              setState((){
              percentage = value.toDouble().toStringAsFixed(0);
              localStorage.setItem("Study goals ${index} percentage", percentage);
              //saves the percentage that was dragged to as the new percentage completed of that study goal
            },
            );
            }
            )
          ),
          Row(
            //creates a row so that percentage done and the actual percentage can be next to eachother
            children: [
              RichText(text: TextSpan(text:"Percentage done: ",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black ))),
              //creates the title of percentage done before the actual percentage is displayed in bold font style
              Text(percentage)
              //displays the percentage
            ],
            mainAxisAlignment: MainAxisAlignment.center,
            //aligns both of those texts to the center of the screen
          )
        ],

      )
      );
  
}
}