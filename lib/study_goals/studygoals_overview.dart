import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudygoalsOverview extends StatelessWidget{
  StudygoalsOverview ({super.key,required this.studygoals});
  final studygoalsData = Provider.of<StudygoalsProvider>(context);

  final List<Studygoals> studygoals;
  List<String> studygoaldescription = <String>['','',''];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Overview")),
      body: Container(
        child: ListView.builder(
          itemCount: studygoals.length,
          itemBuilder: (context, index) {
            return Text(studygoals[index]);
          },
          
        )
            
          
      ),
        
      );

  }
}