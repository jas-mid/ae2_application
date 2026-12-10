import 'dart:convert';

class StudyGoals {
  final String title;
  final String date;
  final String description;
  final String percentage;

  StudyGoals({
  required this.title,
  required this.date,
  required this.description,
  required this.percentage
});

factory StudyGoals.fromJson(Map <String, dynamic> json){
  return StudyGoals(
    title: json['Title'] as String,
    date: json['Date'] as String,
    description: json['Description'] as String,
    percentage: json["Percentage"] as String
  );
}
}

