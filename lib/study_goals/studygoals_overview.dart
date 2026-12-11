import 'package:ae2_application/study_goals/studygoals_creation.dart';
import 'package:ae2_application/study_goals/studygoals_selection.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class StudyGoalsOverview extends StatefulWidget {
  const StudyGoalsOverview({super.key});
  @override
  State<StudyGoalsOverview> createState() => StudygoalsOverviewState();
  //Creates a state for the study goals overview.
}

class StudygoalsOverviewState extends State<StudyGoalsOverview> {
  //Deleting a study goal and moving every later study goal down one place,
  //so the numbering has no gaps and no study goals are hidden or overwritten.
  void _deleteStudyGoal(int index) {
    const fields = ['title', 'description', 'date', 'percentage'];
    final count = localStorage.length ~/ 4;
    for (var i = index; i < count - 1; i++) {
      for (final field in fields) {
        localStorage.setItem(
          "Study goals $i $field",
          localStorage.getItem("Study goals ${i + 1} $field") ?? '',
        );
      }
    }
    //Removing the last study goal, which is now a copy of the one before it.
    for (final field in fields) {
      localStorage.removeItem("Study goals ${count - 1} $field");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            text: "Study Goals Overview",
            style: TextStyle(
              fontSize: 20,
              color: Colors.teal.shade900,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        //Creates a title for the study goals overview page with a nice color and bold font weight.
      ),
      body: Column(
        children: [
          SizedBox(width: 30, height: 30),
          //Adds a good amount of space between the title and the list of study goals.
          Expanded(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context)
                  .copyWith(overscroll: false),
              //Ensures that the scroll function works correctly without a bounce.
              child: CustomScrollView(
                physics: ScrollPhysics(),
                //Adds scroll physics to the widget.
                slivers: <Widget>[
                  SliverList.separated(
                    //Creates a list of study goals, separated so that they are easy to differentiate.
                    itemCount: (localStorage.length / 4).toInt(),
                    itemBuilder: (context, index) {
                      String? studygoaltitle = localStorage.getItem(
                        "Study goals $index title",
                      );
                      String? studygoaldescription = localStorage.getItem(
                        "Study goals $index description",
                      );
                      String? studygoaldate = localStorage.getItem(
                        "Study goals $index date",
                      );
                      String? studygoalspercentage = localStorage.getItem(
                        "Study goals $index percentage",
                      );
                      //Gets all the information from the local storage about all the study goals a student has created.
                      return Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              //Creating a box decoration around every study goal to make it more visually appealing.
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                              //Rounding the corners of the box decoration.
                              color: Color.fromARGB(246, 208, 224, 255),
                              //Matches the color with the home screen buttons.
                              border: Border.all(width: 1),
                              //Adds a border to make it look nicer.
                            ),
                            child: Column(
                              children: [
                                SizedBox(width: 20, height: 20),
                                RichText(
                                  text: TextSpan(
                                    text: studygoaltitle,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                    ),
                                    //Displays the title of each study goal in a medium font size.
                                  ),
                                ),
                                Row(
                                  //Places the Read More and delete buttons next to each other on the same part of the screen.
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  //Adds a space between the delete button and the Read More button.
                                  children: [
                                    TextButton(
                                      onPressed: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                StudygoalsSelection(
                                                  description:
                                                      studygoaldescription!,
                                                  percentage:
                                                      studygoalspercentage!,
                                                  index: index,
                                                  date: studygoaldate!,
                                                  studytitle: studygoaltitle!,
                                                ),
                                          ),
                                        );
                                        setState(() {});
                                        //Navigates users to a more in-depth view of each study goal if they click Read More.
                                      },
                                      child: Text("Read More"),
                                    ),
                                    IconButton(
                                      //Creates an icon button that looks like a bin.
                                      onPressed: () {
                                        _deleteStudyGoal(index);
                                        //Removes all the information about that study goal from the local storage so that it is removed from the overview.
                                        setState(() {});
                                      },
                                      icon: Icon(
                                        Icons.delete,
                                        semanticLabel: "delete study goal",
                                      ),
                                      //Creates the icon for the icon button.
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      //Creates all the spacing for the custom scroll view so that all the study goals are appropriately spaced.
                      return const SizedBox(
                        height: 20.0,
                        width: double.infinity,
                        child: ColoredBox(
                          color: Color.from(
                            alpha: 10,
                            red: 10,
                            green: 10,
                            blue: 10,
                          ),
                        ),
                        //Makes the spaces between the study goals white.
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          ElevatedButton(
            //Creates a button where students can create a study goal.
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StudygoalsCreation()),
              );
              setState(() {});
              //Pushes students to the study goals creation page when the button is pressed.
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(246, 208, 224, 255),
            ),
            //Formats the button to have the same font color as the home screen buttons.
            child: Text("Create a Study Goal"),
            //Creates the text for the button.
          ),

          SizedBox(width: 20, height: 30),
          //Adds a nice space between the bottom of the screen and the Create a Study Goal button.
        ],
      ),
    );
  }
}
