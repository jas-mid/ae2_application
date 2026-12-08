//The courses that are used for logic in the app.

class Course {
  final String courseID;
  final String courseName;

  const Course({required this.courseID, required this.courseName});

  //Converting course data from firestore into app course data.
  factory Course.fromFirestore(String courseID, Map<String, dynamic> data) {
    return Course(
      courseID: courseID,
      courseName: data['name'] as String? ?? '',
    );
  }
}
