//Model for study chats data and course link for Firebase.

class StudyChat {
  //creates studychat class with required variabled
  final String chatID;
  final String chatName;
  final String courseID;
  final List<String> adminIDs;
  final List<String> memberIDs;

  const StudyChat({
    //initalizes study chat
    required this.chatID,
    required this.chatName,
    required this.courseID,
    required this.adminIDs,
    required this.memberIDs,
  });

  //Checks to see if a user is an admin of the chat.
  bool isAdmin(String userID) => adminIDs.contains(userID);

  //Converting Firestore data to populate the app.
  factory StudyChat.fromFirestore(String chatID, Map<String, dynamic> data) {
    return StudyChat(
      chatID: chatID,
      chatName: data['name'] as String? ?? 'Chat',
      courseID: data['courseID'] as String? ?? '',
      adminIDs: List<String>.from(data['adminIDs'] as List<dynamic>? ?? []),
      memberIDs: List<String>.from(data['memberIDs'] as List<dynamic>? ?? []),
    );
  }
}
