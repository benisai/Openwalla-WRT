import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openwalla/config/app_config.dart';
import 'package:openwalla/screens/splash_screen.dart';

void main() {
  test('launcher and store names match the WRT display name', () {
    expect(AppConfig.appName, 'Openwalla-WRT');
    expect(
      File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
      contains('android:label="${AppConfig.appName}"'),
    );
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    for (final key in ['CFBundleDisplayName', 'CFBundleName']) {
      expect(
        RegExp(
          '<key>$key</key>\\s*<string>([^<]+)</string>',
        ).firstMatch(plist)?.group(1),
        AppConfig.appName,
      );
    }
    final project = File(
      'ios/Runner.xcodeproj/project.pbxproj',
    ).readAsStringSync();
    final labels = RegExp(
      'INFOPLIST_KEY_CFBundleDisplayName = "([^"]+)";',
    ).allMatches(project).map((match) => match.group(1));
    expect(labels, hasLength(3));
    expect(labels, everyElement(AppConfig.appName));
    expect(
      File(
        'fastlane/metadata/android/en-US/title.txt',
      ).readAsStringSync().trim(),
      AppConfig.appName,
    );
    expect(
      File('.github/workflows/release.yml').readAsStringSync(),
      contains('release_base="${AppConfig.appName}-v'),
    );
  });

  test(
    'display rename preserves installed app and Dart package identities',
    () {
      expect(
        File('pubspec.yaml').readAsStringSync(),
        startsWith('name: openwalla\n'),
      );
      expect(
        File('android/app/build.gradle.kts').readAsStringSync(),
        contains('applicationId = "app.openwalla.mobile"'),
      );
      expect(
        File('ios/Runner.xcodeproj/project.pbxproj').readAsStringSync(),
        contains('PRODUCT_BUNDLE_IDENTIFIER = app.cogwheel.lucimobile;'),
      );
    },
  );

  for (final width in [320.0, 800.0]) {
    testWidgets('splash brand fits $width with large text', (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text(AppConfig.appName), findsOneWidget);
      expect(
        tester.getSize(find.byType(FittedBox)).width,
        lessThanOrEqualTo(width),
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 3));
    });
  }
}
