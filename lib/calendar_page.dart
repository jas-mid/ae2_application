import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPage extends StatefulWidget{
  const CalendarPage({super.key});

@override
  State <CalendarPage> createState() => _CalendarPage();



}
class _CalendarPage extends State<CalendarPage>{

DateTime _currentdatedisplayed = DateTime.now();
DateTime? _pickeddate; 
CalendarFormat calendarFormat = CalendarFormat.month;

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calendar")),
      body: 
        TableCalendar(
        firstDay: DateTime.utc(2010,10,16),
        lastDay: DateTime.utc(2040,12,30),
        focusedDay: DateTime.now(),
        selectedDayPredicate: (day){
          return isSameDay(_pickeddate, day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _pickeddate=selectedDay;
            _currentdatedisplayed = focusedDay;
          });
        },
        calendarFormat: calendarFormat,
        onFormatChanged: (format){
          setState(() {
            calendarFormat = format;
          });
        },
        onPageChanged: (focusedDay) {
          _currentdatedisplayed = focusedDay;
        },
        ),
      );

  }
}