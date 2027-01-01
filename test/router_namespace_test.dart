import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openwalla/services/router_acl_service.dart';

void main() {
  test(
    'native package IDs and Android activity use the fresh WRT identity',
    () {
      final activity = File(
        'android/app/src/main/kotlin/app/openwalla/wrt/MainActivity.kt',
      );
      expect(
        activity.readAsStringSync(),
        startsWith('package app.openwalla.wrt\n'),
      );
      final gradle = File('android/app/build.gradle.kts').readAsStringSync();
      expect(gradle, contains('namespace = "app.openwalla.wrt"'));
      expect(gradle, contains('applicationId = "app.openwalla.wrt"'));
      final project = File(
        'ios/Runner.xcodeproj/project.pbxproj',
      ).readAsStringSync();
      final ids = RegExp(
        r'PRODUCT_BUNDLE_IDENTIFIER = ([^;]+);',
      ).allMatches(project).map((match) => match.group(1));
      expect(ids, hasLength(6));
      expect(
        ids,
        everyElement(
          isIn(['app.openwalla.wrt', 'app.openwalla.wrt.RunnerTests']),
        ),
      );
    },
  );

  test('component update manifest resolves every renamed source payload', () {
    final manifest = File(
      'openwrt-setup/openwalla-wrt-components.sh',
    ).readAsLinesSync().where((line) => line.startsWith('files/'));
    expect(manifest, isNotEmpty);
    for (final line in manifest) {
      final entry = line.split('|');
      expect(entry, hasLength(4), reason: line);
      expect(
        File('openwrt-setup/${entry[0]}').existsSync(),
        true,
        reason: line,
      );
      if (entry[1].startsWith('/etc/init.d/')) {
        expect(entry[1], startsWith('/etc/init.d/openwalla-wrt-'));
        expect(entry[3], startsWith('openwalla-wrt-'));
      }
    }
  });

  test('router services and permissions use only the WRT namespace', () {
    final inits = Directory(
      'openwrt-setup/files',
    ).listSync().whereType<File>().where((file) => file.path.endsWith('.init'));
    expect(inits, isNotEmpty);
    for (final file in inits) {
      expect(file.uri.pathSegments.last, startsWith('openwalla-wrt-'));
    }
    final acl =
        jsonDecode(File('openwrt-setup/rpcd-acl.json').readAsStringSync())
            as Map<String, dynamic>;
    expect(acl.keys, ['openwalla-wrt']);
    final write = acl['openwalla-wrt']['write']['file'] as Map<String, dynamic>;
    final exposedServices = write.keys.where(
      (path) => path.startsWith('/etc/init.d/openwalla-'),
    );
    expect(exposedServices, isNotEmpty);
    for (final path in exposedServices) {
      expect(path, startsWith('/etc/init.d/openwalla-wrt-'));
      final service = path.split('/').last;
      expect(File('openwrt-setup/files/$service.init').existsSync(), true);
      expect(write[path], contains('exec'));
    }
    expect(
      RouterAclService.aclRouterPath,
      '/usr/share/rpcd/acl.d/openwalla-wrt.json',
    );
    final legacyService = RegExp(r'/etc/init\.d/openwalla-(?!wrt-)[a-z0-9-]+');
    final violations = <String>[];
    for (final root in ['lib', 'openwrt-setup']) {
      for (final file in Directory(
        root,
      ).listSync(recursive: true).whereType<File>()) {
        if (!const [
          '.dart',
          '.sh',
          '.init',
          '.json',
          '.md',
          '.hotplug',
        ].any(file.path.endsWith)) {
          continue;
        }
        if (legacyService.hasMatch(file.readAsStringSync())) {
          violations.add(file.path);
        }
      }
    }
    expect(violations, isEmpty);
  });
}
