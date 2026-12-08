//The main processes commmunicating with firebase are handled here.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

final db = FirebaseFirestore.instance;

//Function to get the current user's ID.
String get currentUserId {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    //Throw an exception if there is no user logged in.
    throw Exception('No user is currently signed in.');
  } else {
    return user.uid;
  }
}
