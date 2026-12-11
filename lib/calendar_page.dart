import 'dart:async';

import 'package:flutter/material.dart';
import 'package:infinite_calendar_view/infinite_calendar_view.dart';
import 'package:ae2_application/data_handling/deadlines_data.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

final EventsController controller = EventsController();
//creates universal controller for the calendar

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
  //creates a state for the calendar
}

class _CalendarPageState extends State<CalendarPage> {

  StreamSubscription<List<Deadline>>? _deadlinesSub;
  //makes a feed of all the subscriptions


  @override
  void initState() {
    super.initState();
    //Selection of what deadlines appear for each user.
    final user = context.read<UserProvider>().user!;
    _deadlinesSub = streamDeadlines(user).listen(_showDeadlines);
    _showStudyGoals();
  }

  //Populating the app calendar with deadlines from firebase.
  void _showDeadlines(List<Deadline> deadlines) {
    //Controller updates calendar events.s
    controller.updateCalendarData((calendarData) {
      //updates the calendar when needing to add or remove deadlines
      for (final dayEvents in calendarData.dayEvents.values) {
        dayEvents.removeWhere((event) => event.data is Deadline);
        //removes deadlines if the deadline has already been met for the event
      }
      //Adding the events to the calendar.
      calendarData.addEvents([
        for (final deadline in deadlines)
          Event(
            isFullDay: true,
            //makes the deadline a full day event
            startTime: deadline.dueDate,
            //adds it on the day the deadline is due
            title: deadline.deadlineName,
            //gives it a name on the calendar
            description: deadline.deadlineDescription,
            //gives it a description for the deadline
            data: deadline,
          ),
      ]);
    });
  }

  void _showStudyGoals(){
    //shows all the study goasl for the user
    controller.updateCalendarData((calendarData){
      for (final dayEvents in calendarData.dayEvents.values) {
        dayEvents.removeWhere((event) => event.data == 'StudyGoal');
        //removes deadlines if the studygaols 
      }
    calendarData.addEvents([
      for(var i=0; i< localStorage.length/4; i++)
      //populates the calendar with all the studygoals of the users
        Event(
          isFullDay: true,
          startTime: DateTime.parse(localStorage.getItem('Study goals $i date')!),
          title: localStorage.getItem("Study goals $i title"),
          description: localStorage.getItem("Study goals $i description"),
          data: 'StudyGoal',
          //assignes the study goals the data of Study goal
          )
    ]);
    }
    );
  }

  @override
  void dispose() {
    _deadlinesSub?.cancel();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calendar")),
      //creates the title of calendar for this page of the app
      body: EventsMonths(
        //builds the calendar in a month view
        controller: controller,
        weekParam: WeekParam(startOfWeekDay: 1, weekHeight: 100),
        //makes the calendar be displayed as monday being the first day and sunday being the last day
      ),
    );
  }
}
