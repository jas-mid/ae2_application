import 'dart:convert';

class Studygoals {
  final String title;
  final String date;
  final String description;
  final String percentage;

  Studygoals({
  required this.title,
  required this.date,
  required this.description,
  required this.percentage
});

factory Studygoals.fromJson(Map <String, dynamic> json){
  return Studygoals(
    title: json['Title'] as String,
    date: json['Date'] as String,
    description: json['Description'] as String,
    percentage: json["Percentage"] as String
  );
}
}

