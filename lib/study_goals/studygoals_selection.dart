import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';


class StudygoalsSelection extends StatefulWidget{
StudygoalsSelection({super.key, required this.description, required this.percentage, required this.index, required this.date, required this.studytitle});
  final String description;
  final String percentage;
  final String date;
  final int index;
  final String studytitle;
  //Creates all the variables that are required for showing a specific study goal.

@override
  State<StudygoalsSelection> createState() => StudygoalsState(description: description,percentage: percentage,date: date, index: index, studytitle: studytitle);
  //Creates a state with all the required inputs for the StudygoalsState class.
  
}

class StudygoalsState extends State<StudygoalsSelection>
{
  StudygoalsState({required this.description, required this.percentage, required this.index, required this.date, required this.studytitle});
  //Creates all the necessary variables for the closer look at a study goal.
  final String description;
  String percentage;
  final String date;
  final int index;
  final String studytitle;
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(title: Text(studytitle)),
      //Creates the title of the page for this part of the app.
      body: Column(
        children: [
          SizedBox(height: 50, width: 30),
          //Adds a decent amount of space between the description of the study goal and the title of it.
          RichText(text: TextSpan(text: "Description:",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
          //Shows the word "Description" in bold before the study goal's description.
          Container(
            decoration: BoxDecoration(
              //Creates a box decoration around the description.
              borderRadius: BorderRadius.all(Radius.circular(10)),
              //Rounds the corners of the box decoration.
              color:Color.fromARGB(246, 208, 224, 255),
              //Makes the decoration have the same color as the home page's buttons.
              border: Border.all(width: 1)
              //Adds a border around the description.
            ),
            padding: EdgeInsets.all(20),
            margin: EdgeInsetsGeometry.all(10),
            //Formats the margins of the box.
            alignment: Alignment.center,
            //Aligns the box with the center of the screen.
            child: RichText(text: TextSpan(text: description, style: TextStyle(color: Colors.black)),textAlign: TextAlign.center,),
            //Shows the description of the study goal with the text being aligned at the center of the screen.
            ),
          SizedBox(width: 30, height: 40),
          //Adds a decent space between the due date and the description of the study goal.
          RichText(text: TextSpan(text:"Due Date:",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),),
          //Adds the text "Due Date:" in bold before the actual date.
          Text(date),
          //Displays the date by which the study goal should be completed.
          SizedBox(width: 30, height: 40),
          //Creates a decent space between the study goal completion date and the percentage done slider.
          Slider(
            //Creates a slider.
            label: "Percentage done",
            value: double.parse(percentage),//Displays the percentage that is associated with that study goal.
            min: 0.0,
            //Creates the min value for the slider.
            max: 100.0,
            //Creates the max value for the slider.
            onChanged: ((value) {
              //Sets the value to wherever the user has dragged the slider.
              setState((){
              percentage = value.toDouble().toStringAsFixed(0);
              localStorage.setItem("Study goals ${index} percentage", percentage);
              //Saves the new percentage as the completed percentage of that study goal.
            },
            );
            }
            )
          ),
          Row(
            //Creates a row so that the "Percentage done" label and the actual percentage can be next to each other.
            children: [
              RichText(text: TextSpan(text:"Percentage done: ",style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black ))),
              //Creates the "Percentage done" title in bold before the actual percentage is displayed.
              Text(percentage)
              //Displays the percentage.
            ],
            mainAxisAlignment: MainAxisAlignment.center,
            //Aligns both of those texts to the center of the screen.
          )
        ],

      )
      );
  
}
}