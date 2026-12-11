//Handling course data with regard to Firestore.
import 'package:ae2_application/models/course.dart';
import 'package:ae2_application/data_handling/firebase_handling.dart';

//Streaming course data to populate the app.
Stream<List<Course>> streamCourses() {
  return db
      .collection('courses')
      .snapshots()
      .map(
        (snapshot) => snapshot.docs
            .map((doc) => Course.fromFirestore(doc.id, doc.data()))
            .toList(),
      );
}
