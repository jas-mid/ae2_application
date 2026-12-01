import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:ae2_application/components/study_card.dart';

class StudygoalsOverview extends StatelessWidget{
  StudygoalsOverview ({super.key,required this.studygoals});
  final Studygoals studygoals;
  List<String> studygoaldescription = <String>['','',''];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Overview")),
      body: Container(
        child: Column(children: [StudygoalsSelection(studygoals: studygoals)],),
      ),
    );

  }
}