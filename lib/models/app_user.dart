//The roles that are used app-wide.
import 'package:cloud_firestore/cloud_firestore.dart';

//Roles listed here.
enum UserRole { student, admin }

//Converting stored text into the role value.
UserRole? roleFromString(String? roleString) => UserRole.values.firstWhere(
  (r) => r.name == roleString,
  //If not known, default to student role.
  orElse: () => UserRole.student,
);

//Making a class to hold the user data.
class AppUser {
  final String userid;
  final String email;
  final UserRole role;
  //List of the courses the user is enrolled in.
  final List<String> courseIDs;

  AppUser({
    required this.userid,
    required this.email,
    required this.role,
    required this.courseIDs,
  });

  bool get isAdmin => role == UserRole.admin;

  //Converting user data from firestore into app user data.
  factory AppUser.fromFirestore(String userid, Map<String, dynamic> data) {
    return AppUser(
      userid: userid,
      email: data['email'] as String? ?? '',
      role: roleFromString(data['role']) ?? UserRole.student,
      courseIDs: List<String>.from(data['courseIDs'] ?? const []),
    );
  }
}
