//Deadlines that will populate within the calendar.

import 'package:cloud_firestore/cloud_firestore.dart';

class Deadline {
  //ID is optional as Firestore assigns one regardless.
  final String? deadlineID;
  final String deadlineName;
  final String deadlineDescription;
  //Due date in DateTime format.
  final DateTime dueDate;
  final List<String> courseIDs;

  Deadline({
    //creates deadline with required fields
    this.deadlineID,
    required this.deadlineName,
    required this.deadlineDescription,
    required this.dueDate,
    required this.courseIDs,
  });

  //Factory for converting deadline data from Firestore into app deadline data.
  factory Deadline.fromFirestore(String deadlineID, Map<String, dynamic> data) {
    return Deadline(
      deadlineID: deadlineID,
      deadlineName: data['name'] as String? ?? '',
      deadlineDescription: data['description'] as String? ?? '',
      dueDate: (data['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      courseIDs: List<String>.from(data['courseIDs'] ?? const []),
    );
  }

  //Converting in-app deadlines to Firestore format.
  Map<String, dynamic> toMap() => {
    'name': deadlineName,
    'description': deadlineDescription,
    'dueDate': Timestamp.fromDate(dueDate),
    'courseIDs': courseIDs,
  };
}
