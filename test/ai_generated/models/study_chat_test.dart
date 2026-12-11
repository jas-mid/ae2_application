// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/models/study_chat.dart (StudyChat)
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================

import 'package:flutter_test/flutter_test.dart';

import 'package:ae2_application/models/study_chat.dart';

void main() {
  group('[AI-generated] StudyChat', () {
    test('stores the chat name it is created with', () {
      // Arrange
      const chatName = 'Maths revision';

      // Act
      const chat = StudyChat(
        chatID: 'chat-1',
        chatName: chatName,
        courseID: 'c1',
        adminIDs: ['u1'],
        memberIDs: ['u1', 'u2'],
      );

      // Assert
      expect(chat.chatName, chatName);
    });
  });
}
