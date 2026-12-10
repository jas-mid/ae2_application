//Data handling for the user profiles from firestore.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ae2_application/data_handling/firebase_handling.dart';
import 'package:ae2_application/models/app_user.dart';

DocumentReference<Map<String, dynamic>> userDoc(String userID) =>
    db.collection('users').doc(userID);

//Creating a profile for new users.
Future<void> ensureUserProfileExists(User authUser) async {
  //Checking to make sure profiles don't get overwritten.
  final ref = userDoc(authUser.uid);
  final snapshot = await ref.get();

  if (!snapshot.exists) {
    await ref.set({
      'email': authUser.email ?? '',
      'role': UserRole.student.name,
      'courseIDs': [],
    });
  }
}

//Streaming a user's profile.
Stream<AppUser?> streamUser(String userID) {
  return userDoc(userID).snapshots().map(
    (snapshot) => snapshot.exists
        ? AppUser.fromFirestore(snapshot.id, snapshot.data()!)
        : null,
  );
}

//Saving the courses that a user is enrolled in.
Future<void> setCourses(List<String> courseIDs) =>
    userDoc(currentUserId).update({'courseIDs': courseIDs});
