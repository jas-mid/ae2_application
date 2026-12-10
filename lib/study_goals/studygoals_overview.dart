import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/study_goals/studygoals_creation.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

class StudyGoalsOverview extends StatefulWidget{
  const StudyGoalsOverview ({super.key});   
  @override
  State<StudyGoalsOverview> createState() => StudyGoalsOverviewState();

}


class StudyGoalsOverviewState extends State<StudyGoalsOverview>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(text: "Study Goals Overview", style: TextStyle(fontSize: 20,color: Colors.teal.shade900, fontWeight: FontWeight.bold), ),),
        ),
      body: Column(
        children: [
        SizedBox(width: 30,height: 30,) ,
        Expanded(
        child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
        child: CustomScrollView(
          physics: ScrollPhysics(),
          slivers: <Widget>[
            SliverList.separated(
          itemCount: (localStorage.length/4).toInt(),
          itemBuilder: (context, index) {
            String? studygoaltitle = localStorage.getItem("Study goals $index title");
            String? studygoaldescription = localStorage.getItem("Study goals $index description");
            String? studygoaldate = localStorage.getItem("Study goals $index date");
            String? studygoalspercentage = localStorage.getItem("Study goals $index percentage");
            return Column(
              children: [Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  color:Color.fromARGB(246, 208, 224, 255),
                  border: Border.all(width: 1)
                ),
              child: Column(
                children: [
                  SizedBox(width: 20,height: 20),
                  RichText(text: TextSpan(
                    text: studygoaltitle,
                    style: TextStyle(color: Colors.black, fontSize: 15)
                  ),
                  ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => StudyGoalsSelection(description: studygoaldescription!, percentage: studygoalspercentage!, index: index, date: studygoaldate!, studytitle: studygoaltitle!)));
              }, child: Text("Read More"),),  
              IconButton(
              onPressed: (){
                localStorage.removeItem("Study goals $index title");
                localStorage.removeItem("Study goals $index description");
                localStorage.removeItem("Study goals $index date");
                localStorage.removeItem("Study goals $index percentage");
                setState((){});
              }, 
              icon: Icon(Icons.delete),
              )
                ]
              )
                ]
              ),
            ),
              
              ]
            );
          }, separatorBuilder: (BuildContext context, int index) {
              return const SizedBox(
                height: 20.0,
                width: double.infinity,
                child: ColoredBox(color: Color.from(alpha: 10, red: 10, green: 10, blue: 10)),
              );
            },
            )
          ]
        ),
        )
        ),
        ElevatedButton(
          onPressed: (){
            Navigator.push(context,  MaterialPageRoute(builder: (context) => StudygoalsCreation()));
          },
          style: ElevatedButton.styleFrom( backgroundColor: Color.fromARGB(246, 208, 224, 255),),
          child: Text("Create a Study goal"),
          ),
          
          SizedBox(width:20 ,height:30 ,),
        ]
      ),
    );
      

  }

}