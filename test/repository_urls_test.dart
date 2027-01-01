import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openwalla/config/app_config.dart';
import 'package:openwalla/utils/router_setup_commands.dart';

void main() {
  test('app links and connectivity checks use the WRT repository', () {
    const repository = 'https://github.com/benisai/Openwalla-WRT';
    expect(AppConfig.githubRepositoryUrl, repository);
    expect(AppConfig.githubIssuesUrl, '$repository/issues');
    expect(
      AppConfig.privacyPolicyUrl,
      '$repository/blob/main/PRIVACY_POLICY.md',
    );
    expect(
      AppConfig.githubPubspecUrl,
      'https://raw.githubusercontent.com/benisai/Openwalla-WRT/main/pubspec.yaml',
    );
    expect(
      kOpenwallaInternetPreflightCommand,
      contains('/benisai/Openwalla-WRT/main/openwrt-setup/'),
    );
  });

  test('active sources and documentation do not link to the former repo', () {
    final obsolete = RegExp(r'''benisai/Openwalla(?:-APK)?(?=[/'"}.\s]|$)''');
    final files = <File>[
      for (final path in [
        'README.md',
        'CONTRIBUTING.md',
        'RELEASING.md',
        'PRIVACY_POLICY.md',
      ])
        File(path),
      for (final root in [
        'lib',
        'openwrt-setup',
        'openwalla-server',
        'scripts',
        '.github',
        'fastlane',
      ])
        ...Directory(root)
            .listSync(recursive: true)
            .whereType<File>()
            .where(
              (file) => const [
                '.dart',
                '.sh',
                '.md',
                '.yml',
                '.yaml',
                '.txt',
                '.json',
              ].any(file.path.endsWith),
            ),
    ];
    expect(
      files
          .where((file) => obsolete.hasMatch(file.readAsStringSync()))
          .map((file) => file.path),
      isEmpty,
    );
  });
}
