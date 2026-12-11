
import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/models/studygoals.dart';
import 'dart:convert';
class StudygoalsParse {
  static List<Studygoals> parse(String jsonstring){
    final List<dynamic> parsedjsonlist = json.decode(jsonstring);
    return parsedjsonlist.map((jsonItem) => Studygoals.fromJson(
      jsonItem as Map<String,dynamic>)).toList();
  }
}