// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/models/studygoals.dart (Studygoals)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================

import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/models/studygoals.dart';

void main() {
  group('[AI-generated] Studygoals.fromJson', () {
    test('throws a TypeError when the required "Title" key is missing', () {
      // Arrange
      final json = <String, dynamic>{
        'Date': '02.12.2026',
        'Description': 'No title given.',
        'Percentage': '0',
      };

      // Act
      Studygoals parseGoal() => Studygoals.fromJson(json);

      // Assert
      expect(parseGoal, throwsA(isA<TypeError>()));
    });
  });
}
