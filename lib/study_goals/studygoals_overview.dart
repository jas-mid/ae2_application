import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudygoalsOverview extends StatelessWidget{
  StudygoalsOverview ({super.key,required this.studygoals});

  final List<Studygoals> studygoals;
  @override
  Widget build(BuildContext context) {
    final studygoalsData = Provider.of<StudygoalsProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Study Goals Overview")),
      body: Center(
        child: ListView.builder(
          itemCount: studygoals.length,
          itemBuilder: (context, index) {
            final Studygoals = studygoalsData.StdygoalsList[index];
            return ListTile(
              title: Text(Studygoals.title),
              subtitle: Text(Studygoals.description),

            );
          },
          
        )
            
          
      ),
        
      );

  }
}