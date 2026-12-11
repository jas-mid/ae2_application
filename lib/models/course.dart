//The courses that are used for logic in the app.

class Course {
  //creates a course
  final String courseID;
  final String courseName;

  const Course({required this.courseID, required this.courseName});

  //Converting course data from Firestore into app course data.
  factory Course.fromFirestore(String courseID, Map<String, dynamic> data) {
    return Course(
      courseID: courseID,
      courseName: data['name'] as String? ?? '',
    );
  }
}
