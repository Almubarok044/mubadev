import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mubadev/core/widgets/custom_navbar.dart';
import 'package:mubadev/core/widgets/responsive_layout.dart';

import 'test_helper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await setupLocalizationForTesting();
  });

  const viewports = [
    Size(320, 568),   // Small Mobile (iPhone SE 1st gen)
    Size(360, 740),   // Standard Mobile (Android / Samsung Galaxy)
    Size(768, 1024),  // Tablet (iPad Mini / Portrait)
    Size(1366, 768),  // Laptop (HD Laptop)
    Size(1920, 1080), // Desktop (Full HD)
  ];

  for (final vp in viewports) {
    testWidgets('Responsiveness test on viewport ${vp.width.toInt()}x${vp.height.toInt()}', (
      tester,
    ) async {
      tester.view.physicalSize = vp;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());
      addTearDown(() => tester.view.resetDevicePixelRatio());

      await tester.runAsync(() async {
        await tester.pumpWidget(
          createLocalizedTestWidget(
            child: const Scaffold(
              body: ResponsiveLayout(
                mobile: Text('LAYOUT_MOBILE'),
                tablet: Text('LAYOUT_TABLET'),
                desktop: Text('LAYOUT_DESKTOP'),
              ),
              bottomNavigationBar: CustomBottomNavbar(activeMenu: 'Home'),
            ),
          ),
        );
        await tester.pump();
        await tester.pumpAndSettle();

        // Verify correct layout mode is triggered
        if (vp.width < 768) {
          expect(find.text('LAYOUT_MOBILE'), findsOneWidget);
        } else if (vp.width < 1024) {
          expect(find.text('LAYOUT_TABLET'), findsOneWidget);
        } else {
          expect(find.text('LAYOUT_DESKTOP'), findsOneWidget);
        }

        // Verify navbar renders without throwing overflow exception
        expect(find.byType(CustomBottomNavbar), findsOneWidget);
      });
    });
  }
}
