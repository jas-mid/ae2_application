import 'dart:convert';

class Studygoals {
  final String title;
  final String date;
  final String description;

  Studygoals({
  required this.title,
  required this.date,
  required this.description
});

factory Studygoals.fromJson(Map <String, dynamic> json){
  return Studygoals(
    title: json['Title'] as String,
    date: json['Date'] as String,
    description: json['Description'] as String);
}
}

