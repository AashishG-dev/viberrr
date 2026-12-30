import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:Bloomee/core/constants/setting_keys.dart';
import 'package:Bloomee/core/utils/app_distribution.dart';
import 'package:Bloomee/services/db/db_provider.dart';
import 'package:Bloomee/services/db/dao/settings_dao.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

bool isUpdateAvailable(
    String currentVer, String currentBuild, String newVer, String newBuild,
    {bool checkBuild = true}) {
  // Normalize versions and builds and compare component-wise.
  List<int> parseVersion(String v) {
    v = v.replaceFirst(RegExp(r'^v'), '');
    final parts = v.split('.');
    return parts.map((p) {
      final m = RegExp(r'^(\d+)').firstMatch(p);
      return m != null ? int.parse(m.group(1)!) : 0;
    }).toList();
  }

  List<int> currentParts = parseVersion(currentVer);
  List<int> newParts = parseVersion(newVer);

  final maxLen = currentParts.length > newParts.length
      ? currentParts.length
      : newParts.length;
  for (int i = 0; i < maxLen; i++) {
    final cur = i < currentParts.length ? currentParts[i] : 0;
    final neu = i < newParts.length ? newParts[i] : 0;
    if (neu > cur) return true;
    if (neu < cur) return false;
  }

  if (checkBuild && !Platform.isLinux) {
    int parseBuild(String b) {
      try {
        final parsed = int.parse(b);
        return parsed > 1000 ? parsed % 1000 : parsed;
      } catch (_) {
        final m = RegExp(r'(\d+)').firstMatch(b);
        return m != null ? int.parse(m.group(1)!) : 0;
      }
    }

    final curBuild = parseBuild(currentBuild);
    final newBuildNum = parseBuild(newBuild);
    if (newBuildNum > curBuild) return true;
    if (newBuildNum < curBuild) return false;
  }

  return false;
}

Future<Map<String, dynamic>> githubUpdate(
    {Duration timeout = const Duration(seconds: 6)}) async {
  final url =
      'https://api.github.com/repos/AashishG-dev/viberrr/releases/latest';
  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  try {
    final response = await http
        .get(Uri.parse(url), headers: {'Accept': 'application/vnd.github+json'})
        .timeout(timeout);
    log("GitHub response status code: ${response.statusCode}",
        name: 'UpdaterTools');
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final tag = (data['tag_name'] as String?) ?? '';
      // Tag format: v1.0.15 or v1.0.15+15
      final tagParts = tag.split('+');
      final versionPart =
          tagParts.isNotEmpty ? tagParts[0].replaceFirst('v', '') : '';
      final buildPart = tagParts.length > 1 ? tagParts[1] : '';

      String? download = extractUpUrl(data);
      download ??= (data['html_url'] as String?) ??
          'https://github.com/AashishG-dev/viberrr/releases';

      return {
        'source': 'github',
        'newVer': versionPart,
        'newBuild': buildPart,
        'download_url': download,
        'currVer': packageInfo.version,
        'currBuild': (int.tryParse(packageInfo.buildNumber) ?? 0) > 1000
            ? ((int.tryParse(packageInfo.buildNumber) ?? 0) % 1000).toString()
            : packageInfo.buildNumber,
        'results': isUpdateAvailable(
          packageInfo.version,
          packageInfo.buildNumber,
          versionPart.isNotEmpty ? versionPart : '0.0.0',
          buildPart.isNotEmpty ? buildPart : '0',
          checkBuild: buildPart.isNotEmpty,
        ),
      };
    } else {
      throw Exception('GitHub returned ${response.statusCode}');
    }
  } catch (e, st) {
    log('GitHub update check failed: $e\n$st', name: 'UpdaterTools');
    rethrow;
  }
}

Future<Map<String, dynamic>>? _sessionCheck;

/// The update check, run once per session and shared by every caller (the
/// startup dialog, the inbox, the "Check for updates" page). [force] asks
/// again, e.g. when the user opens that page.
Future<Map<String, dynamic>> getAppUpdates({bool force = false}) {
  if (force || _sessionCheck == null) _sessionCheck = _checkForUpdates();
  return _sessionCheck!;
}

/// Checks GitHub Releases for AashishG-dev/viberrr and returns a consistent map.
Future<Map<String, dynamic>> _checkForUpdates() async {
  Map<String, dynamic> updates;
  if (AppDistribution.updatesManagedExternally) {
    // Store installs update through the Store; never point at other builds.
    final packageInfo = await PackageInfo.fromPlatform();
    updates = {
      'results': false,
      'currVer': packageInfo.version,
      'currBuild': packageInfo.buildNumber,
      'newVer': packageInfo.version,
      'newBuild': packageInfo.buildNumber,
      'source': 'store',
    };
  } else {
    try {
      updates = await githubUpdate();
    } catch (e) {
      log('GitHub release check failed: $e', name: 'UpdaterTools');
      try {
        final packageInfo = await PackageInfo.fromPlatform();
        updates = {
          'results': false,
          'error': 'Failed to check remote releases',
          'currVer': packageInfo.version,
          'currBuild': packageInfo.buildNumber,
          'source': 'none',
        };
      } catch (e3) {
        updates = {
          'results': false,
          'error':
              'Failed to check remote releases and failed to read local package info',
          'source': 'none',
        };
      }
    }
  }

  try {
    // Contains the latest changelog read by the user. [eg. v2.11.6+171] (can be null)
    final readChangelogs = await SettingsDAO(DBProvider.db)
        .getSettingStr(SettingKeys.readChangelogs);
    final currVer = "v${updates['currVer']}";
    final newVer = "v${updates['newVer']}";

    log('Current version: $currVer, New version: $newVer, Read changelogs: $readChangelogs',
        name: 'UpdaterTools');

    if (currVer == newVer &&
        (readChangelogs == null || readChangelogs != currVer)) {
      final changelogText = await fetchChangelog();
      updates['changelogs'] = changelogText;
    } else {
      updates['changelogs'] = null;
    }
  } catch (e, st) {
    log('Attaching changelog failed: $e\n$st', name: 'UpdaterTools');
    updates['changelogs'] = null;
  }

  // log('Update check completed: $updates', name: 'UpdaterTools');

  return updates;
}

/// Fetch the project's CHANGELOG.md from the hosted GitHub Pages site.
/// Returns the changelog text on success, or null on any failure.
Future<String?> fetchChangelog(
    {Duration timeout = const Duration(seconds: 6)}) async {
  return null;
}

String? extractUpUrl(Map<String, dynamic> data) {
  final assets = data["assets"];
  if (assets is! List) return null;
  for (final element in assets) {
    final url = element["browser_download_url"]?.toString() ?? '';
    final lower = url.toLowerCase();
    if (Platform.isWindows && (lower.contains("windows") || lower.endsWith(".exe"))) {
      return url;
    } else if (Platform.isAndroid && (lower.contains("android") || lower.endsWith(".apk"))) {
      return url;
    }
  }
  return null;
}
