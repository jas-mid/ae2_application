import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/utils/studygoals_parse.dart';
import 'package:flutter/material.dart';

class StudygoalsProvider extends ChangeNotifier {
  List<Studygoals> _StudygoalsList = [];

  List<Studygoals> get StudygoalsList => _StudygoalsList;

  Future<void> loadStudygoals(BuildContext context) async {
    try {
      final jsonstring = await DefaultAssetBundle.of(context)
          .loadString('assets/studyoverview.json');

      final studygoals = StudygoalsParse.parse(jsonstring);

      _StudygoalsList = studygoals;
      notifyListeners();
    } catch (e) {
      print('Error:$e');
    }
  }
}
