//The roles that are used app-wide.

//Roles listed here.
enum UserRole { student, admin }

//Converting stored text into the role value.
UserRole roleFromString(String? roleString) => UserRole.values.firstWhere(
  (r) => r.name == roleString,
  //If not known, default to the student role.
  orElse: () => UserRole.student,
);

//Making a class to hold the user data.
class AppUser {
  //creates class user with specifications
  final String userID;
  final String email;
  final UserRole role;
  //List of the courses the user is enrolled in.
  final List<String> courseIDs;

  AppUser({
    //creates appuser with required fields
    required this.userID,
    required this.email,
    required this.role,
    required this.courseIDs,
  });

  bool get isAdmin => role == UserRole.admin;
  //boolean to see if a user is an admin

  //Converting user data from Firestore into app user data.
  factory AppUser.fromFirestore(String userID, Map<String, dynamic> data) {
    return AppUser(
      userID: userID,
      email: data['email'] as String? ?? '',
      role: roleFromString(data['role']),
      courseIDs: List<String>.from(data['courseIDs'] ?? const []),
    );
  }
}
