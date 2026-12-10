import 'package:ae2_application/study_goals/studygoals_creation.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

class StudyGoalsOverview extends StatefulWidget{
  const StudyGoalsOverview ({super.key});   
  @override
  State<StudyGoalsOverview> createState() => StudyGoalsOverviewState();
  //creates a state for studygoals overview

}


class StudyGoalsOverviewState extends State<StudyGoalsOverview>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(text: "Study Goals Overview", style: TextStyle(fontSize: 20,color: Colors.teal.shade900, fontWeight: FontWeight.bold), ),),
          //creates a title for the study goals overview page with a nice color and bold font weight
        ),
      body: Column(
        children: [
        SizedBox(width: 30,height: 30,) ,
        //adds good amount of space between the title and the list of study goals
        Expanded(
        child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
        //ensures that the scroll function works correctly without a bouunce
        child: CustomScrollView(
          physics: ScrollPhysics(),
          //adds scroll physics to the widget
          slivers: <Widget>[
            SliverList.separated(
              //creates a list of the study goals seperated so that they are easy to differentiate
          itemCount: (localStorage.length/4).toInt(),
          itemBuilder: (context, index) {
            String? studygoaltitle = localStorage.getItem("Study goals $index title");
            String? studygoaldescription = localStorage.getItem("Study goals $index description");
            String? studygoaldate = localStorage.getItem("Study goals $index date");
            String? studygoalspercentage = localStorage.getItem("Study goals $index percentage");
            //gets all the information from the local storage about all the study goals a student has created
            return Column(
              children: [Container(
                decoration: BoxDecoration(
                  //creating a box decoration that is around every study goal to make it look more visually appealing
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  //rounding the conrners of the box decoration
                  color:Color.fromARGB(246, 208, 224, 255),
                  //matched the color with the home screen buttons
                  border: Border.all(width: 1)
                  //added a border to make it look nicer
                ),
              child: Column(
                children: [
                  SizedBox(width: 20,height: 20),
                  RichText(text: TextSpan(
                    text: studygoaltitle,
                    style: TextStyle(color: Colors.black, fontSize: 15)
                    //creates the title of all the study goals in a medium font size
                  ),
                  ),
              Row(
                //makes the read more button and delete button be on the same part of the screen next to each other
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //adds a space between the delete button and the read more button
                children: [
                  TextButton(onPressed: () async{
                await Navigator.push(context, MaterialPageRoute(builder: (context) => StudyGoalsSelection(description: studygoaldescription!, percentage: studygoalspercentage!, index: index, date: studygoaldate!, studytitle: studygoaltitle!)));
                setState(() {});
                //navigates users to the more in depth view of each study goal if they click read more
              }, child: Text("Read More"),),  
              IconButton(
                //creates a icon button that looks like a bin
              onPressed: (){
                localStorage.removeItem("Study goals $index title");
                localStorage.removeItem("Study goals $index description");
                localStorage.removeItem("Study goals $index date");
                localStorage.removeItem("Study goals $index percentage");
                //removes all the infromation about that study goal from the local storage so that it is removed from the overview
                setState((){});
              }, 
              icon: Icon(Icons.delete,semanticLabel: "delete study goal",),
              //creates the icon for the icon button
              )
                ]
              )
                ]
              ),
            ),
              
              ]
            );
          }, separatorBuilder: (BuildContext context, int index) {
            //creates all the spacing for the custom scroll view so that all the study goals are appropriatley spaced
              return const SizedBox(
                height: 20.0,
                width: double.infinity,
                child: ColoredBox(color: Color.from(alpha: 10, red: 10, green: 10, blue: 10)),
                //makes the spaces white in between the study goals
              );
            },
            )
          ]
        ),
        )
        ),
        ElevatedButton(
          //creates a button where students can create a study goal
          onPressed: () async {
            await Navigator.push(context,  MaterialPageRoute(builder: (context) => StudygoalsCreation()));
            setState(() {});
            //pushes students to the study goals creation page when button is pressed
          },
          style: ElevatedButton.styleFrom( backgroundColor: Color.fromARGB(246, 208, 224, 255),),
          //formats the button to have the same font color as the home screen buttons
          child: Text("Create a Study goal"),
          //creates the text for the button
          ),
          
          SizedBox(width:20 ,height:30 ),
          //adds a nice space between the bottom of the screen and the creaty a Study goal button
        ]
      ),
    );
      

  }

}