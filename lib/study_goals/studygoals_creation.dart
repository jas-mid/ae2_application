import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:ae2_application/calendar_page.dart';
import 'package:infinite_calendar_view/infinite_calendar_view.dart';



class StudygoalsCreation extends StatelessWidget{


StudygoalsCreation({super.key});

//creaates required fields for creating a study goal
  String title='';
  String description='';
  String date = '';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Creation"),),
      //creates the title of the page for study goals creation
      body: Center(
        child: Column(children: [
          SizedBox(width:20 ,height:30),
          //adds a good distance between title of page and first question
          Text("What title would you like for your study goal?"),
              TextField(
                decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Study Goal Title"
                ),
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  title = value;
                  
                },
                //aks students what their study goals is and gets them to input a title for it
              ),
              SizedBox(width:20 ,height:30),
              //adds a good distance between first question and second question
              Text("What is the description of your study goal?"),
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Study Goal Description"
                ),
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  description= value;
                },
              ),
              //asks students to input a description for their study goal they want to create
              SizedBox(width:20 ,height:30),
              //adds a good distance between the second and third question
              Text("By when would you like to finish this? (Year-Month-Day)"),
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Study Goal Date",
                  hintText: "Year-Month-Day"
                ),
                keyboardType: TextInputType.datetime,
                onChanged: (value) {
                  date= value.toString();
                },
                //creates a text field that ass students by when they would like to finish their goal and lets them input it
              ),
              SizedBox(width:20 ,height:30),
              //adds a good distance between the submit button and the third question
              ElevatedButton(
                //creates a submit button that pushes users to the calendar page after creating their goal
                onPressed: () {
                  int index = (localStorage.length/4).toInt();
                  //saves their answers into their local storage so that it will still be there when they close and open the app
                  if(DateTime.tryParse(date) != null){
                  localStorage.setItem("Study goals ${index} title", title);
                  localStorage.setItem("Study goals ${index} description", description);
                  localStorage.setItem("Study goals ${index} date", date);
                  localStorage.setItem("Study goals ${index} percentage", "0");
                  Navigator.pushReplacement(context,  MaterialPageRoute(builder: (context) => CalendarPage()));
                  //pushes them to the Calendar page
                  final event = Event(
                    //creates a full day event with all the information the student has put in for their study goal
                    isFullDay: true,
                    startTime: DateTime.parse(localStorage.getItem("Study goals ${index} date")!),
                    title: localStorage.getItem("Study goals ${index} title")!
                    );
                    controller.updateCalendarData((CalendarData){
                      //updates the controller so that their study goal appears on their calendar
                      CalendarData.addEvents([event]);
                      });  
                  }
                  else{
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                      title: Text("Unusable Date"),
                      content: Text("Date is not in the correct format.Try inputting it again in the format Year-Month-Day"),
                      actions: <Widget>[
                        ElevatedButton(
                          onPressed: (){
                            Navigator.pop(context);
                          }, 
                          child: Text("close"))

                      ],
                      )
                    );
                  }         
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
