// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/models/app_user.dart (roleFromString, AppUser)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================

import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/models/app_user.dart';

void main() {
  group('[AI-generated] roleFromString', () {
    test('returns UserRole.admin when given the string "admin"', () {
      // Arrange
      const storedRole = 'admin';

      // Act
      final role = roleFromString(storedRole);

      // Assert
      expect(role, UserRole.admin);
    });

    test('defaults to UserRole.student when given an unrecognised role', () {
      // Arrange
      const storedRole = 'superuser';

      // Act
      final role = roleFromString(storedRole);

      // Assert
      expect(role, UserRole.student);
    });
  });

  group('[AI-generated] AppUser.fromFirestore', () {
    test(
      'uses an empty email, the student role and no courses when fields are missing',
      () {
        // Arrange
        const userID = 'uid-without-profile-fields';
        final emptyData = <String, dynamic>{};

        // Act
        final user = AppUser.fromFirestore(userID, emptyData);

        // Assert
        expect(user.userID, userID);
        expect(user.email, isEmpty);
        expect(user.role, UserRole.student);
        expect(user.isAdmin, isFalse);
        expect(user.courseIDs, isEmpty);
      },
    );
  });
}
