import 'dart:async';

import 'package:flutter/material.dart';
import 'package:infinite_calendar_view/infinite_calendar_view.dart';
import 'package:ae2_application/data_handling/deadlines_data.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

final EventsController controller = EventsController();
//Creates a universal controller for the calendar.

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
  //Creates a state for the calendar.
}

class _CalendarPageState extends State<CalendarPage> {
  StreamSubscription<List<Deadline>>? _deadlinesSub;
  //Makes a feed of all the subscriptions.

  @override
  void initState() {
    super.initState();
    //Selection of what deadlines appear for each user.
    final user = context.read<UserProvider>().user!;
    _deadlinesSub = streamDeadlines(user).listen(_showDeadlines);
    _showStudygoals();
  }

  //Populating the app calendar with deadlines from Firebase.
  void _showDeadlines(List<Deadline> deadlines) {
    //Controller updates calendar events.
    controller.updateCalendarData((calendarData) {
      //Updates the calendar when deadlines need to be added or removed.
      for (final dayEvents in calendarData.dayEvents.values) {
        dayEvents.removeWhere((event) => event.data is Deadline);
        //Removes deadlines if the deadline has already been met for the event.
      }
      //Adding the events to the calendar.
      calendarData.addEvents([
        for (final deadline in deadlines)
          Event(
            isFullDay: true,
            //Makes the deadline a full-day event.
            startTime: deadline.dueDate,
            //Adds it on the day the deadline is due.
            title: deadline.deadlineName,
            //Gives it a name on the calendar.
            description: deadline.deadlineDescription,
            //Gives it a description for the deadline.
            data: deadline,
          ),
      ]);
    });
  }

  void _showStudygoals() {
    //Shows all the study goals for the user.
    controller.updateCalendarData((calendarData) {
      for (final dayEvents in calendarData.dayEvents.values) {
        dayEvents.removeWhere((event) => event.data == 'StudyGoal');
        //Removes existing study goal events so they aren't added twice.
      }
      calendarData.addEvents([
        for (var i = 0; i < localStorage.length / 4; i++)
          //Populates the calendar with all of the user's study goals,
          //skipping any with a missing or invalid date.
          if (DateTime.tryParse(
                localStorage.getItem('Study goals $i date') ?? '',
              )
              case final date?)
            Event(
              isFullDay: true,
              startTime: date,
              title: localStorage.getItem("Study goals $i title"),
              //gets the title of the study goal from the local storage
              description: localStorage.getItem("Study goals $i description"),
              //gets the description of the study goal from the local storage
              data: 'StudyGoal',
              //Tags the event as a study goal so it can be told apart from deadlines.
            ),
      ]);
    });
  }

  @override
  void dispose() {
    _deadlinesSub?.cancel();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calendar")),
      //Creates the calendar title for this page of the app.
      body: EventsMonths(
        //Builds the calendar in a month view.
        controller: controller,
        weekParam: WeekParam(startOfWeekDay: 1, weekHeight: 100),
        //Displays the calendar with Monday as the first day of the week and Sunday as the last.
      ),
    );
  }
}
