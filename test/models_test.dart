// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/utils/models.dart (roleFromString, AppUser)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================
import 'dart:io';

import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localstorage/localstorage.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:ae2_application/models/app_user.dart';
import 'package:ae2_application/models/course.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/models/study_chat.dart';

//Points local storage at a temporary folder so the tests never touch the real app data.
class _TempPathProvider extends PathProviderPlatform {
  _TempPathProvider(this.path);
  final String path;
  @override
  Future<String?> getApplicationDocumentsPath() async => path;
}

//Saves a study goal under the same keys that StudygoalsCreation uses.
void _saveStudyGoal(int index, String title, String description, String date,
    String percentage) {
  localStorage.setItem('Study goals $index title', title);
  localStorage.setItem('Study goals $index description', description);
  localStorage.setItem('Study goals $index date', date);
  localStorage.setItem('Study goals $index percentage', percentage);
}

void main() {
  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('studygoals_test');
    PathProviderPlatform.instance = _TempPathProvider(dir.path);
    await initLocalStorage();
  });

  group('Study goals (local storage)', () {
    setUp(() => localStorage.clear());

    testWidgets('A saved goal is read back from its keys on the Read More page.',
        (tester) async {
      _saveStudyGoal(0, 'Learn German', 'Vocab', '2027-03-11', '10');

      await tester.pumpWidget(const MaterialApp(home: StudyGoalsOverview()));
      expect(find.text('Learn German', findRichText: true), findsOneWidget);

      await tester.tap(find.text('Read More'));
      await tester.pumpAndSettle();

      expect(find.text('Vocab', findRichText: true), findsOneWidget);
      expect(find.text('2027-03-11'), findsOneWidget);
      expect(find.text('10'), findsOneWidget);
    });

    testWidgets('The overview lists every saved goal in order.', (tester) async {
      _saveStudyGoal(0, 'Learn UI', 'Widgets', '2027-01-01', '0');
      _saveStudyGoal(1, 'Learn Firebase', 'Firestore', '2027-02-01', '50');

      await tester.pumpWidget(const MaterialApp(home: StudyGoalsOverview()));

      expect(find.text('Read More'), findsNWidgets(2));
      final first = tester.getTopLeft(find.text('Learn UI', findRichText: true));
      final second =
          tester.getTopLeft(find.text('Learn Firebase', findRichText: true));
      expect(first.dy, lessThan(second.dy));
    });
  });

  group('Firestore models', () {
    test('AppUser reads courseIDs and stores the document ID as userID.', () {
      final user = AppUser.fromFirestore('uid123', {
        'email': 'a@b.com',
        'role': 'admin',
        'courseIDs': ['c1', 'c2'],
      });
      expect(user.userID, 'uid123');
      expect(user.courseIDs, ['c1', 'c2']);
      expect(user.isAdmin, isTrue);
    });

    test('Course stores the document ID as courseID.', () {
      final course = Course.fromFirestore('c1', {'name': 'Maths'});
      expect(course.courseID, 'c1');
      expect(course.courseName, 'Maths');
    });

    test('Deadline reads and writes the courseIDs field.', () {
      final due = DateTime(2026, 12, 25);
      final deadline = Deadline.fromFirestore('d1', {
        'name': 'Essay',
        'description': 'Write it',
        'dueDate': Timestamp.fromDate(due),
        'courseIDs': ['c1'],
      });
      expect(deadline.deadlineID, 'd1');
      expect(deadline.courseIDs, ['c1']);
      final map = deadline.toMap();
      expect(map['courseIDs'], ['c1']);
      expect(map.containsKey('courseIds'), isFalse);
    });

    test('StudyChat reads courseID, adminIDs and memberIDs.', () {
      final chat = StudyChat.fromFirestore('chat1', {
        'name': 'Maths chat',
        'courseID': 'c1',
        'adminIDs': ['u1'],
        'memberIDs': ['u1', 'u2'],
      });
      expect(chat.chatID, 'chat1');
      expect(chat.courseID, 'c1');
      expect(chat.memberIDs, ['u1', 'u2']);
      expect(chat.isAdmin('u1'), isTrue);
      expect(chat.isAdmin('u2'), isFalse);
    });
  });
}
