import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:flutter/material.dart';


class StudygoalsSelection extends StatelessWidget{

  const StudygoalsSelection({super.key, required this.studygoals});

  final Studygoals studygoals;

  @override
  Widget build(BuildContext context) {
    return Card(
     child:  ExpansionTile(
        title: Text(studygoals.title),
        subtitle: Text(studygoals.description),
        children: [
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.only(left: 75),
            child: Column(
              children: [
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                  )
                  ),
                  TextButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> StudygoalsOverview(studygoals: studygoals),
                      ),
                      );
                    }, 
                    child: Text("Give more details"))
              ],
            ),
          )
        ],
        )
    );
  }
}