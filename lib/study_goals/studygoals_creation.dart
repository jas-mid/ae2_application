import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:ae2_application/calendar_page.dart';

class StudygoalsCreation extends StatefulWidget {
  const StudygoalsCreation({super.key});

  @override
  State<StudygoalsCreation> createState() => _StudygoalsCreationState();
}

class _StudygoalsCreationState extends State<StudygoalsCreation> {
  //Creates the required fields for creating a study goal.
  String title = '';
  String description = '';
  String date = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Creation")),
      //Creates the title of the page for study goals creation.
      body: Center(
        child: Column(
          children: [
            SizedBox(width: 20, height: 30),
            //Adds a good distance between the page title and the first question.
            Text("What title would you like for your study goal?"),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Study Goal Title",
              ),
              keyboardType: TextInputType.text,
              onChanged: (value) {
                title = value;
              },
              //Asks students what their study goal is and gets them to input a title for it.
            ),
            SizedBox(width: 20, height: 30),
            //Adds a good distance between the first and second questions.
            Text("What is the description of your study goal?"),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Study Goal Description",
              ),
              keyboardType: TextInputType.text,
              onChanged: (value) {
                description = value;
              },
            ),
            //Asks students to input a description for the study goal they want to create.
            SizedBox(width: 20, height: 30),
            //Adds a good distance between the second and third questions.
            Text("By when would you like to finish this? (Year-Month-Day)"),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Study Goal Date",
                hintText: "Year-Month-Day",
              ),
              keyboardType: TextInputType.datetime,
              onChanged: (value) {
                date = value.toString();
              },
              //Creates a text field that asks students by when they would like to finish their goal and lets them input it.
            ),
            SizedBox(width: 20, height: 30),
            //Adds a good distance between the submit button and the third question.
            ElevatedButton(
              //Creates a submit button that pushes users to the calendar page after creating their goal.
              onPressed: () {
                int index = (localStorage.length / 4).toInt();
                //Saves their answers into their local storage so that they will still be there when they close and reopen the app.
                if (DateTime.tryParse(date) != null) {
                  localStorage.setItem("Study goals ${index} title", title);
                  localStorage.setItem(
                    "Study goals ${index} description",
                    description,
                  );
                  localStorage.setItem("Study goals ${index} date", date);
                  localStorage.setItem("Study goals ${index} percentage", "0");
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => CalendarPage()),
                  );
                  //Pushes them to the Calendar page.
                } else {
                  showDialog(
                    //Adds a dialog to the widget to show that the user has not entered a valid date.
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Unusable Date"),
                      content: Text(
                        "Date is not in the correct format. Try entering it again in the format Year-Month-Day.",
                      ),
                      actions: <Widget>[
                        ElevatedButton(
                          //Creates a button so that the user can close the alert.
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Close"),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Text("Submit"),
              style: ElevatedButton.styleFrom(
                fixedSize: Size(100, 50),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
