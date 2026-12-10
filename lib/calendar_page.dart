import 'dart:async';

import 'package:flutter/material.dart';
import 'package:infinite_calendar_view/infinite_calendar_view.dart';
import 'package:ae2_application/data_handling/deadlines_data.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:provider/provider.dart';

final EventsController controller = EventsController();

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  GlobalKey<EventsMonthsState> calendarKey = GlobalKey<EventsMonthsState>();
  StreamSubscription<List<Deadline>>? _deadlinesSub;

  @override
  void initState() {
    super.initState();
    //Selection of what deadlines appear for each user.
    final user = context.read<UserProvider>().user!;
    _deadlinesSub = streamDeadlines(user).listen(_showDeadlines);
  }

  //Populating the app calendar with deadlines from firebase.
  void _showDeadlines(List<Deadline> deadlines) {
    //Controller updates calendar events.s
    controller.updateCalendarData((calendarData) {
      for (final dayEvents in calendarData.dayEvents.values) {
        dayEvents.removeWhere((event) => event.data is Deadline);
      }
      //Adding the events to the calendar.
      calendarData.addEvents([
        for (final deadline in deadlines)
          Event(
            isFullDay: true,
            startTime: deadline.dueDate,
            title: deadline.deadlineName,
            description: deadline.deadlineDescription,
            data: deadline,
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
      body: EventsMonths(
        key: calendarKey,
        controller: controller,
        weekParam: WeekParam(startOfWeekDay: 1, weekHeight: 100),
      ),
    );
  }
}
