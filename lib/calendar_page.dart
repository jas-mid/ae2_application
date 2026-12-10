import 'dart:io';

import 'package:flutter/material.dart';
import 'package:infinite_calendar_view/infinite_calendar_view.dart';

final EventsController controller = EventsController();

class CalendarPage extends StatelessWidget{

GlobalKey<EventsMonthsState> calendarkey = GlobalKey<EventsMonthsState>();


@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calendar")),
      body: EventsMonths(
        key: calendarkey,
        controller: controller,
        weekParam: WeekParam(
          startOfWeekDay: 1,
          weekHeight: 100,
        ),
        
        )
    );

  }
  

    }