import 'dart:convert';

class Studygoals {
  final String title;
  final DateTime date;
  final String description;

  Studygoals({
  required this.title,
  required this.date,
  required this.description
});

factory Studygoals.fromJson(Map <String, DateTime> json){
  return Studygoals(
    title: json['Title'] as String, 
    date: json['Date'] as DateTime, 
    description: json['Description'] as String);
}
}


