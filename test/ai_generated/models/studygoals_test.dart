// =============================================================================
// AI-GENERATED UNIT TESTS
// Tool: Claude Code (Claude Opus 5.5)
// Date: 11/12/2026
// Unit under test: lib/study_goals/studygoals_creation.dart (StudygoalsCreation)
// Replaces the earlier Studygoals.fromJson test: the Studygoals model was
// removed and study goals are now saved straight to local storage.
// Every test follows the Arrange-Act-Assert (AAA) pattern.
// =============================================================================

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localstorage/localstorage.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:ae2_application/study_goals/studygoals_creation.dart';

//Points local storage at a temporary folder so the test never touches the real app data.
class _TempPathProvider extends PathProviderPlatform {
  _TempPathProvider(this.path);
  final String path;
  @override
  Future<String?> getApplicationDocumentsPath() async => path;
}

void main() {
  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('studygoals_creation');
    PathProviderPlatform.instance = _TempPathProvider(dir.path);
    await initLocalStorage();
  });

  setUp(() => localStorage.clear());

  group('[AI-generated] StudygoalsCreation submit', () {
    testWidgets('rejects a date that is not Year-Month-Day and saves nothing',
        (tester) async {
      // Arrange
      await tester.pumpWidget(const MaterialApp(home: StudygoalsCreation()));
      await tester.enterText(
          find.widgetWithText(TextField, 'Study Goal Title'), 'Learn German');
      await tester.enterText(
          find.widgetWithText(TextField, 'Study Goal Description'), 'Vocab');
      await tester.enterText(
          find.widgetWithText(TextField, 'Study Goal Date'), '11.03.2027');

      // Act
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Unusable Date'), findsOneWidget);
      expect(localStorage.length, 0);
    });
  });
}
