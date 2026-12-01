import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:table_calendar/table_calendar.dart';
class CalendarPage extends StatelessWidget{

 @override
  Widget build(BuildContext context) {
        return  TableCalendar(
        firstDay: DateTime.utc(2010,10,16),
        lastDay: DateTime.utc(2040,12,30),
        focusedDay: DateTime.now(),
      );

  }
}