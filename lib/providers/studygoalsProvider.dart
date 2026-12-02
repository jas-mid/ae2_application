import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/utils/studygoals_parse.dart';
import 'package:flutter/material.dart';

class StudygoalsProvider extends ChangeNotifier{

  List<Studygoals> _StudygoalsList=[];

  List<Studygoals> get StdygoalsList => _StudygoalsList;

  Future<void> loadStudyGoals (BuildContext context) async{
    try{
      final jsonstring = await DefaultAssetBundle.of(context).loadString('assets/studygoalsoverview.json');

      final studygoals = StudygoalsParse.parse(jsonstring);

      _StudygoalsList = studygoals;
      notifyListeners();
    }catch(e){
      print('Error:$e');
    }
  }
}