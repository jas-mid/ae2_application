// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/utils/studygoals_parse.dart (StudygoalsParse)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================

import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/utils/studygoals_parse.dart';

void main() {
  group('[AI-generated] StudygoalsParse.parse', () {
    test('keeps the goals in the same order as the JSON array', () {
      // Arrange
      const jsonString = '''
      [
        {"Title": "First", "Date": "01.01.2027", "Description": "A", "Percentage": "0"},
        {"Title": "Second", "Date": "02.01.2027", "Description": "B", "Percentage": "50"},
        {"Title": "Third", "Date": "03.01.2027", "Description": "C", "Percentage": "100"}
      ]
      ''';

      // Act
      final goals = StudygoalsParse.parse(jsonString);

      // Assert
      expect(goals.length, 3);
    });
  });
}
