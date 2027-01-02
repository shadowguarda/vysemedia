import 'package:flutter_test/flutter_test.dart';
import 'package:vyse_tv/data/updates/github_update_checker.dart';

void main() {
  test('GithubReleaseInfo.isNewer compares semver tags correctly', () {
    expect(GithubReleaseInfo.isNewer('1.7.0+28', 'v1.8.0'), isTrue);
    expect(GithubReleaseInfo.isNewer('1.7.0+28', 'v1.7.1'), isTrue);
    expect(GithubReleaseInfo.isNewer('1.7.0+28', 'v1.7.0'), isFalse);
    expect(GithubReleaseInfo.isNewer('1.8.0+29', 'v1.7.9'), isFalse);
    expect(GithubReleaseInfo.isNewer('1.9.0', 'v2.0.0'), isTrue);
  });

  test('GithubReleaseInfo.fromJson extracts apk download url and notes', () {
    final info = GithubReleaseInfo.fromJson({
      'tag_name': 'v1.8.0',
      'html_url': 'https://github.com/shadowguarda/vysemedia/releases/tag/v1.8.0',
      'body': 'Changelog notes',
      'assets': [
        {'name': 'build-metadata.txt', 'browser_download_url': 'https://example.com/meta.txt'},
        {'name': 'VyseMedia-v1.8.0-arm64-v8a.apk', 'browser_download_url': 'https://example.com/app.apk'},
      ],
    });
    expect(info, isNotNull);
    expect(info!.version, '1.8.0');
    expect(info.apkUrl, 'https://example.com/app.apk');
    expect(info.notes, 'Changelog notes');
  });
}
