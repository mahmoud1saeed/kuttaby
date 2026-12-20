import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'app_update_info.dart';
import 'version_comparator.dart';

typedef UpdateProgressCallback = void Function(double? progress);

class GithubUpdateService {
  GithubUpdateService({
    http.Client? client,
    Future<String> Function()? currentVersionProvider,
    Future<Directory> Function()? tempDirProvider,
    Future<OpenResult> Function(String path)? openFile,
  }) : _client = client ?? http.Client(),
       _currentVersionProvider =
           currentVersionProvider ?? _defaultCurrentVersion,
       _tempDirProvider = tempDirProvider ?? getTemporaryDirectory,
       _openFile = openFile ?? _defaultOpenFile;

  static const String latestReleaseUrl =
      'https://api.github.com/repos/mahmoud1saeed/kuttaby/releases/latest';
  static const Duration _timeout = Duration(seconds: 10);

  final http.Client _client;
  final Future<String> Function() _currentVersionProvider;
  final Future<Directory> Function() _tempDirProvider;
  final Future<OpenResult> Function(String path) _openFile;
  bool _hasAutoChecked = false;

  static Future<String> _defaultCurrentVersion() async {
    final info = await PackageInfo.fromPlatform();
    return info.version;
  }

  static Future<OpenResult> _defaultOpenFile(String path) =>
      OpenFilex.open(path, type: 'application/vnd.android.package-archive');

  Future<String> getCurrentVersion() => _currentVersionProvider();

  Future<AppUpdateInfo?> checkForUpdateOnce() async {
    if (_hasAutoChecked) return null;
    _hasAutoChecked = true;
    return checkForUpdate();
  }

  Future<AppUpdateInfo?> checkForUpdate({String? currentVersion}) async {
    try {
      final response = await _client
          .get(
            Uri.parse(latestReleaseUrl),
            headers: const {'Accept': 'application/vnd.github+json'},
          )
          .timeout(_timeout);
      if (response.statusCode != 200) return null;

      final data = jsonDecode(utf8.decode(response.bodyBytes));
      if (data is! Map<String, dynamic>) return null;

      final rawTag = data['tag_name'] as String?;
      if (rawTag == null || rawTag.trim().isEmpty) return null;

      final installedVersion = currentVersion ?? await getCurrentVersion();
      if (!VersionComparator.isNewer(rawTag, installedVersion)) return null;

      final apkUrl = selectApkDownloadUrl(data['assets']);
      if (apkUrl == null) return null;

      final notes = (data['body'] as String? ?? '').trim();
      return AppUpdateInfo(
        version: VersionComparator.normalize(rawTag),
        downloadUrl: apkUrl,
        releaseNotes: notes,
      );
    } catch (_) {
      return null;
    }
  }

  static String? selectApkDownloadUrl(Object? rawAssets) {
    if (rawAssets is! List) return null;
    String? firstApkUrl;
    for (final item in rawAssets) {
      if (item is! Map<String, dynamic>) continue;
      final name = (item['name'] as String? ?? '').toLowerCase();
      final url = item['browser_download_url'] as String?;
      if (url == null || url.isEmpty || !name.endsWith('.apk')) continue;
      if (name.contains('arm64-v8a')) return url;
      firstApkUrl ??= url;
    }
    return firstApkUrl;
  }

  Future<String?> downloadAndInstall(
    AppUpdateInfo update, {
    UpdateProgressCallback? onProgress,
  }) async {
    IOSink? sink;
    try {
      final request = http.Request('GET', Uri.parse(update.downloadUrl));
      final streamed = await _client.send(request).timeout(_timeout);
      if (streamed.statusCode != 200) {
        return 'تعذّر تحميل ملف التحديث. حاول لاحقاً.';
      }

      final tempDir = await _tempDirProvider();
      final file = File(p.join(tempDir.path, 'kuttaby-${update.version}.apk'));
      sink = file.openWrite();

      final totalBytes = streamed.contentLength ?? 0;
      var receivedBytes = 0;
      await for (final chunk in streamed.stream) {
        sink.add(chunk);
        receivedBytes += chunk.length;
        onProgress?.call(totalBytes > 0 ? receivedBytes / totalBytes : null);
      }
      await sink.flush();
      await sink.close();
      sink = null;

      final result = await _openFile(file.path);
      if (result.type != ResultType.done) {
        return 'تم تحميل التحديث لكن تعذّر فتح المثبّت.';
      }
      return null;
    } catch (_) {
      await sink?.close();
      return 'حدث خطأ أثناء تحميل التحديث. تحقق من الاتصال وحاول مجدداً.';
    }
  }
}
