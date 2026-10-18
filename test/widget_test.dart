import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mubadev/features/portfolio/models/project_model.dart';
import 'package:mubadev/features/portfolio/screens/project_detail_screen.dart';

import 'test_helper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await setupLocalizationForTesting();
  });

  test('each project has a valid live demo URL and complete metadata', () {
    for (final project in ProjectModel.projects) {
      expect(project.id, isNotEmpty);
      expect(project.title, isNotEmpty);
      expect(project.demoUrl, isNotEmpty);
      expect(project.hasValidDemoUrl, isTrue);
      expect(project.duration, isNot('-'));
      expect(project.teamRole, isNot('-'));
      expect(project.status, isNot('-'));
      expect(project.year, isNotEmpty);
      expect(project.country, isNotEmpty);
    }
  });

  testWidgets(
    'project detail screen shows translated live demo button and metadata in English',
    (tester) async {
      final project = ProjectModel.projects.first;

      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());
      addTearDown(() => tester.view.resetDevicePixelRatio());

      await tester.runAsync(() async {
        await tester.pumpWidget(
          createLocalizedTestWidget(
            child: ProjectDetailScreen(project: project),
            locale: const Locale('en'),
          ),
        );
        await tester.pump();
        await tester.pumpAndSettle();

        // Verify translated elements in English
        expect(find.text('Live Demo'), findsOneWidget);
        expect(find.text('Final Project'), findsOneWidget);
        expect(find.text('Project Overview'), findsOneWidget);
        expect(find.text('Information'), findsOneWidget);
        expect(find.text('Duration'), findsOneWidget);
        expect(find.text('Team & Role'), findsOneWidget);
        expect(find.text('Status'), findsOneWidget);
        expect(find.text('IoT & Mobile Researcher'), findsOneWidget);
        expect(find.text('Completed'), findsOneWidget);
      });
    },
  );

  testWidgets('project detail screen shows translated metadata in Indonesian', (
    tester,
  ) async {
    final project = ProjectModel.projects.first;

    tester.view.physicalSize = const Size(1440, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    await tester.runAsync(() async {
      await tester.pumpWidget(
        createLocalizedTestWidget(
          child: ProjectDetailScreen(project: project),
          locale: const Locale('id'),
        ),
      );
      await tester.pump();
      await tester.pumpAndSettle();

      // Verify translated elements in Indonesian
      expect(find.text('Live Demo'), findsOneWidget);
      expect(find.text('Proyek Tugas Akhir'), findsOneWidget);
      expect(find.text('Informasi'), findsOneWidget);
      expect(find.text('Durasi'), findsOneWidget);
      expect(find.text('Tim & Peran'), findsOneWidget);
      expect(find.text('Status'), findsOneWidget);
      expect(find.text('Peneliti IoT & Mobile'), findsOneWidget);
      expect(find.text('Selesai'), findsOneWidget);
    });
  });
}
