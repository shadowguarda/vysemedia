import 'dart:convert';

import 'package:http/http.dart' as http;

/// Info about the latest GitHub Release for `shadowguarda/vysemedia`.
class GithubReleaseInfo {
  const GithubReleaseInfo({
    required this.tagName,
    required this.version,
    required this.htmlUrl,
    required this.notes,
    this.apkUrl,
  });

  final String tagName;
  final String version;
  final String htmlUrl;
  final String notes;
  final String? apkUrl;

  static String normalizeVersion(String tag) {
    final trimmed = tag.trim();
    return trimmed.startsWith('v') || trimmed.startsWith('V') ? trimmed.substring(1) : trimmed;
  }

  /// Returns true when [latestTag] represents a strictly newer semantic version than [currentVersion].
  static bool isNewer(String currentVersion, String latestTag) {
    final cur = normalizeVersion(currentVersion).split('+').first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
    final lat = normalizeVersion(latestTag).split('+').first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
    final len = cur.length > lat.length ? cur.length : lat.length;
    for (var i = 0; i < len; i++) {
      final a = i < cur.length ? cur[i] : 0;
      final b = i < lat.length ? lat[i] : 0;
      if (b > a) return true;
      if (b < a) return false;
    }
    return false;
  }

  static GithubReleaseInfo? fromJson(Map<String, dynamic> json) {
    final tag = json['tag_name'];
    final html = json['html_url'];
    if (tag is! String || tag.isEmpty || html is! String || html.isEmpty) return null;
    String? apk;
    final assets = json['assets'];
    if (assets is List) {
      for (final a in assets) {
        if (a is Map) {
          final name = '${a['name'] ?? ''}'.toLowerCase();
          final url = a['browser_download_url'];
          if (name.endsWith('.apk') && url is String && url.isNotEmpty) {
            apk = url;
            break;
          }
        }
      }
    }
    return GithubReleaseInfo(
      tagName: tag,
      version: normalizeVersion(tag),
      htmlUrl: html,
      notes: '${json['body'] ?? ''}'.trim(),
      apkUrl: apk,
    );
  }
}

/// Checks GitHub Releases API (`shadowguarda/vysemedia`) for newer APK tags without requiring auth.
abstract final class GithubUpdateChecker {
  static const defaultRepo = 'shadowguarda/vysemedia';

  static Future<GithubReleaseInfo?> fetchLatest({
    String repo = defaultRepo,
    http.Client? client,
  }) async {
    final uri = Uri.parse('https://api.github.com/repos/$repo/releases/latest');
    final c = client ?? http.Client();
    final owns = client == null;
    try {
      final res = await c.get(
        uri,
        headers: const {'Accept': 'application/vnd.github+json', 'User-Agent': 'VyseMedia-Updater'},
      ).timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) return null;
      final decoded = jsonDecode(res.body);
      if (decoded is! Map<String, dynamic>) return null;
      return GithubReleaseInfo.fromJson(decoded);
    } catch (_) {
      return null;
    } finally {
      if (owns) c.close();
    }
  }
}
