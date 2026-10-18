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

  testWidgets(
    'ProjectDetailScreen renders project title, technologies, and localized info cards',
    (WidgetTester tester) async {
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

        // Verify Project Title
        expect(find.text(project.title), findsOneWidget);

        // Verify Technologies chips
        for (final tech in project.technologies) {
          expect(find.text(tech), findsWidgets);
        }

        // Verify Live Demo button
        expect(find.text('Live Demo'), findsOneWidget);

        // Verify Info Cards
        expect(find.text('Duration'), findsOneWidget);
        expect(find.text('Team & Role'), findsOneWidget);
        expect(find.text('Status'), findsOneWidget);
      });
    },
  );

  testWidgets(
    'ProjectDetailScreen renders all projects in dataset without errors or crashes',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());
      addTearDown(() => tester.view.resetDevicePixelRatio());

      await tester.runAsync(() async {
        for (final project in ProjectModel.projects) {
          await tester.pumpWidget(
            createLocalizedTestWidget(
              child: ProjectDetailScreen(project: project),
              locale: const Locale('en'),
            ),
          );
          await tester.pump();
          await tester.pumpAndSettle();

          expect(find.text(project.title), findsOneWidget);
          expect(find.byType(ProjectDetailScreen), findsOneWidget);
        }
      });
    },
  );
}
