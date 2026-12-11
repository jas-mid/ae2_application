// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/data_handling/authentication.dart (signIn)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
//
// This test only covers the empty-input check, which runs before Firebase is
// called, so it does not need a Firebase connection or mocks.
// =============================================================================

import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/data_handling/authentication.dart';

void main() {
  group('[AI-generated] signIn input validation', () {
    test('rejects with the empty-fields message when the email is only whitespace', () {
      // Arrange
      const email = '    ';
      const password = 'correct-horse-battery';

      // Act
      final result = signIn(email, password);

      // Assert
      expect(result, throwsA('Email and password cannot be empty.'));
    });
  });
}
