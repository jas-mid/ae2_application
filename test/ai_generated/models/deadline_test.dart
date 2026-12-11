// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/models/deadline.dart (Deadline)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/models/deadline.dart';

void main() {
  group('[AI-generated] Deadline.toMap', () {
    test('converts the due date into a Firestore Timestamp', () {
      // Arrange
      final dueDate = DateTime(2027, 1, 15, 17, 0);
      final deadline = Deadline(
        deadlineName: 'Software Engineering Report',
        deadlineDescription: 'Submit via Canvas',
        dueDate: dueDate,
        courseIDs: const ['CSCI6206'],
      );

      // Act
      final map = deadline.toMap();

      // Assert
      expect(map['dueDate'], isA<Timestamp>());
      expect((map['dueDate'] as Timestamp).toDate(), dueDate);
    });
  });

  group('[AI-generated] Deadline.fromFirestore', () {
    test('rebuilds the same deadline from the map produced by toMap', () {
      // Arrange
      final original = Deadline(
        deadlineName: 'Exam revision',
        deadlineDescription: 'Chapters 1 to 4',
        dueDate: DateTime(2027, 3, 10, 9, 30),
        courseIDs: const ['c1', 'c2'],
      );
      final storedData = original.toMap();

      // Act
      final restored = Deadline.fromFirestore('deadline-42', storedData);

      // Assert
      expect(restored.deadlineID, 'deadline-42');
      expect(restored.deadlineName, original.deadlineName);
      expect(restored.deadlineDescription, original.deadlineDescription);
      expect(restored.dueDate, original.dueDate);
      expect(restored.courseIDs, original.courseIDs);
    });

    test('falls back to the current date when the due date is missing', () {
      // Arrange
      final data = <String, dynamic>{'name': 'Undated deadline'};

      // Act
      final deadline = Deadline.fromFirestore('d-no-date', data);

      // Assert
      expect(deadline.dueDate.day, DateTime.now().day);
    });
  });
}
