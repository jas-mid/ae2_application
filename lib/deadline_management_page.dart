import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ae2_application/data_handling/course_data.dart';
import 'package:ae2_application/data_handling/deadlines_data.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:ae2_application/models/course.dart';

class DeadlineManagementPage extends StatelessWidget {
  const DeadlineManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserProvider>().user!;
    //creates provider
    return Scaffold(
      appBar: AppBar(title: Text("Deadlines")),
      //Loading the courses first, then the deadlines to put under each one.
      body: StreamBuilder<List<Course>>(
        stream: streamCourses(),
        builder: (context, courseSnapshot) {
          return StreamBuilder<List<Deadline>>(
            stream: streamDeadlines(user),
            builder: (context, deadlineSnapshot) {
              //Error handling and loading states.
              if (courseSnapshot.hasError || deadlineSnapshot.hasError) {
                return const Center(child: Text("Failed to load deadlines."));
              }
              if (!courseSnapshot.hasData || !deadlineSnapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final courses = courseSnapshot.data!;
              final deadlines = deadlineSnapshot.data!;

              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        for (final course in courses) ...[
                          //displays the course heading
                          ListTile(
                            title: Text(
                              course.courseName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                //makes the course heading be bold
                              ),
                            ),
                          ),
                          //Deadlines belonging to this course.
                          for (final deadline in deadlines.where(
                            (d) => d.courseIDs.contains(course.courseID),
                          ))
                            ListTile(
                              leading: const Icon(Icons.assignment),
                              title: Text(deadline.deadlineName),
                              subtitle: Text(
                                deadline.dueDate.toString().split(' ')[0],
                              ),
                            ),
                          //Handling courses with no deadlines.
                          if (!deadlines.any(
                            (d) => d.courseIDs.contains(course.courseID),
                          ))
                            const ListTile(title: Text("No deadlines.")),
                          const Divider(),
                        ],
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => showCreateDeadline(context, courses),
                        child: const Text("Create New Deadline"),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

//Menu for creating new deadlines.
void showCreateDeadline(BuildContext context, List<Course> courses) {
  final titleController = TextEditingController();
  DateTime? dueDate;
  String? courseID;

  showDialog(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: const Text("Create deadline"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //Input for the deadline title.
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
              //Rebuilding so the Save button updates as you type.
              onChanged: (_) => setState(() {}),
            ),
            //Displays all courses so the user can select which one the deadline is for.
            DropdownButton<String>(
              hint: const Text("Course"),
              value: courseID,
              isExpanded: true,
              items: [
                for (final c in courses)
                  DropdownMenuItem(
                    value: c.courseID,
                    child: Text(c.courseName),
                  ),
              ],
              onChanged: (value) => setState(() => courseID = value),
            ),
            //Input for the due date (latest 2030).
            TextButton(
              child: Text(
                dueDate == null
                    ? "Select due date"
                    : dueDate.toString().split(' ')[0],
              ),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );
                setState(() => dueDate = picked ?? dueDate);
              },
            ),
          ],
        ),
        actions: [
          //Cancel button.
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          //Save button that only works when all fields are filled.
          ElevatedButton(
            onPressed:
                titleController.text.trim().isEmpty ||
                    dueDate == null ||
                    courseID == null
                ? null
                : () async {
                    try {
                      await createDeadline(
                        Deadline(
                          deadlineName: titleController.text.trim(),
                          deadlineDescription: '',
                          dueDate: dueDate!,
                          courseIDs: [courseID!],
                        ),
                      );
                      if (context.mounted) Navigator.pop(context);
                    } catch (e) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Couldn't save deadline: $e")),
                      );
                    }
                  },
            child: const Text("Save"),
          ),
        ],
      ),
    ),
  );
}
