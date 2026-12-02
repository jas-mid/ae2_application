import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudygoalsOverview extends StatelessWidget{
  StudygoalsOverview ({super.key});

  @override
  Widget build(BuildContext context) {
    final studygoalsData = Provider.of<StudygoalsProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Overview")),
      body: Center(
        child: ListView.builder(
          itemCount: studygoalsData.StdygoalsList.length,
          itemBuilder: (context, index) {
            final studygoals = studygoalsData.StdygoalsList[index];
            return ListTile(
              title: Text(studygoals.title),
              subtitle: Text(studygoals.description),

            );
          },
          
        )
            
          
      ),
        
      );

  }
}