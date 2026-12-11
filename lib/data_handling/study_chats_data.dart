//Handling the study chats data in Firestore.
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ae2_application/data_handling/firebase_handling.dart';
import 'package:ae2_application/models/app_user.dart';
import 'package:ae2_application/models/study_chat.dart';

//Hierarchy where admins see all chats and students see only their courses' chats.
Stream<List<StudyChat>> streamChatsFor(AppUser user) {
  Query<Map<String, dynamic>> query = db.collection('chats');
  if (!user.isAdmin) {
    //Accounting for the user having no courses.
    if (user.courseIDs.isEmpty) return Stream.value([]);
    query = query.where('courseID', whereIn: user.courseIDs);
  }
  return query.snapshots().map(
    (snapshot) => snapshot.docs
        .map((doc) => StudyChat.fromFirestore(doc.id, doc.data()))
        .toList(),
  );
}

//Handling of messages inside an individual chat.
CollectionReference<Map<String, dynamic>> messageRef(String chatID) =>
    db.collection('chats').doc(chatID).collection('messages');

Future<void> sendMessage(String chatID, String text) {
  return messageRef(chatID).add({
    'authorID': currentUserID,
    'text': text,
    'createdAt': FieldValue.serverTimestamp(),
  });
}
