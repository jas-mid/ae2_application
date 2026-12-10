import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/utils/studygoals_parse.dart';
import 'package:flutter/material.dart';

class StudyGoalsProvider extends ChangeNotifier{

  List<StudyGoals> _StudygoalsList=[];

  List<StudyGoals> get StdygoalsList => _StudygoalsList;

  Future<void> loadStudyGoals (BuildContext context) async{
    try{
      final jsonstring = await DefaultAssetBundle.of(context).loadString('assets/studyoverview.json');

      final studygoals = StudyGoalsParse.parse(jsonstring);

      _StudygoalsList = studygoals;
      notifyListeners();
    }catch(e){
      print('Error:$e');
    }
  }
}