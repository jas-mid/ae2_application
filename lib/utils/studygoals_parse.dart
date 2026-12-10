
import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/models/studygoals.dart';
import 'dart:convert';
class StudyGoalsParse {
  static List<StudyGoals> parse(String jsonstring){
    final List<dynamic> parsedjsonlist = json.decode(jsonstring);
    return parsedjsonlist.map((jsonItem) => StudyGoals.fromJson(
      jsonItem as Map<String,dynamic>)).toList();
  }
}