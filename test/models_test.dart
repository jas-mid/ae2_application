// Unit tests for the data models and the Firestore field names they read and write.

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/models/app_user.dart';
import 'package:ae2_application/models/course.dart';
import 'package:ae2_application/models/deadline.dart';
import 'package:ae2_application/models/study_chat.dart';
import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/utils/studygoals_parse.dart';

void main() {
  group('Studygoals', () {
    test('Round-trips through JSON using the existing keys.', () {
      final goal = Studygoals(
        title: 'Learn German',
        date: '11.03.2027',
        description: 'Vocab',
        percentage: '10',
        id: 'goal-1',
      );
      final json = goal.toJson();
      expect(
        json.keys,
        containsAll(['Title', 'Date', 'Description', 'Percentage', 'id']),
      );
      final back = Studygoals.fromJson(json);
      expect(back.title, 'Learn German');
      expect(back.date, '11.03.2027');
      expect(back.description, 'Vocab');
      expect(back.percentage, '10');
      expect(back.id, 'goal-1');
    });

    test('StudygoalsParse reads the bundled studyoverview.json asset.', () {
      final jsonString = File('assets/studyoverview.json').readAsStringSync();
      final goals = StudygoalsParse.parse(jsonString);
      expect(goals, isNotEmpty);
      expect(goals.first, isA<Studygoals>());
      expect(goals.first.title, 'Learn UI');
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
