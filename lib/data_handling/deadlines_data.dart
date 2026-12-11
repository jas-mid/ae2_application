//Handling deadline data and Firebase integration.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ae2_application/data_handling/firebase_handling.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/models/app_user.dart';

CollectionReference<Map<String, dynamic>> get _deadlinesRef =>
    db.collection('deadlines');

//Admin function to create a new deadline for a course.
Future<void> createDeadline(Deadline deadline) async {
  await _deadlinesRef.add({
    ...deadline.toMap(),
    'createdBy': currentUserID,
    'createdAt': FieldValue.serverTimestamp(),
  });
}

//Streaming deadlines for users to see.
Stream<List<Deadline>> streamDeadlines(AppUser user) {
  Query<Map<String, dynamic>> query = _deadlinesRef;
  //Checking to see if the user is a student or admin to determine what deadlines they can see.
  if (!user.isAdmin) {
    //Making sure the list isn't empty.
    if (user.courseIDs.isEmpty) return Stream.value([]);
    query = query.where('courseIDs', arrayContainsAny: user.courseIDs);
  }
  return query.snapshots().map((snapshot) {
    final deadlines = snapshot.docs
        .map((doc) => Deadline.fromFirestore(doc.id, doc.data()))
        .toList();

    deadlines.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return deadlines;
    //returns the deadline
  });
}
