import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kuttaby/core/update/github_update_service.dart';

void main() {
  String releaseJson({
    required String tagName,
    String body = 'إصلاحات وتحسينات',
    required List<Map<String, String>> assets,
  }) => jsonEncode({'tag_name': tagName, 'body': body, 'assets': assets});

  http.Response jsonResponse(String body, [int statusCode = 200]) =>
      http.Response.bytes(
        utf8.encode(body),
        statusCode,
        headers: const {'content-type': 'application/json; charset=utf-8'},
      );

  Map<String, String> asset(String name, String url) => {
    'name': name,
    'browser_download_url': url,
  };

  group('GithubUpdateService.selectApkDownloadUrl', () {
    test('prefers arm64-v8a apk when multiple apks exist', () {
      final url = GithubUpdateService.selectApkDownloadUrl([
        asset('kuttaby-release.aab', 'https://example.com/app.aab'),
        asset('app-armeabi-v7a-release.apk', 'https://example.com/v7a.apk'),
        asset('app-arm64-v8a-release.apk', 'https://example.com/arm64.apk'),
      ]);
      expect(url, 'https://example.com/arm64.apk');
    });

    test('falls back to first apk when no arm64-v8a exists', () {
      final url = GithubUpdateService.selectApkDownloadUrl([
        asset('checksums.txt', 'https://example.com/checksums.txt'),
        asset('kuttaby-universal.apk', 'https://example.com/universal.apk'),
      ]);
      expect(url, 'https://example.com/universal.apk');
    });

    test('returns null when no apk asset exists', () {
      final url = GithubUpdateService.selectApkDownloadUrl([
        asset('source.zip', 'https://example.com/source.zip'),
      ]);
      expect(url, isNull);
    });
  });

  group('GithubUpdateService.checkForUpdate', () {
    test('returns update info when remote version is newer', () async {
      final client = MockClient(
        (_) async => jsonResponse(
          releaseJson(
            tagName: 'v1.2.0',
            body: 'ميزة جديدة',
            assets: [
              asset(
                'kuttaby-arm64-v8a.apk',
                'https://example.com/kuttaby-arm64.apk',
              ),
            ],
          ),
        ),
      );
      final service = GithubUpdateService(
        client: client,
        currentVersionProvider: () async => '1.1.0',
      );

      final result = await service.checkForUpdate();
      expect(result, isNotNull);
      expect(result!.version, '1.2.0');
      expect(result.releaseNotes, 'ميزة جديدة');
      expect(result.downloadUrl, 'https://example.com/kuttaby-arm64.apk');
    });

    test('returns null when current version is up to date', () async {
      final client = MockClient(
        (_) async => jsonResponse(
          releaseJson(
            tagName: 'v1.0.0',
            assets: [asset('kuttaby.apk', 'https://example.com/kuttaby.apk')],
          ),
        ),
      );
      final service = GithubUpdateService(
        client: client,
        currentVersionProvider: () async => '1.0.0',
      );

      expect(await service.checkForUpdate(), isNull);
    });

    test('returns null silently on HTTP error or offline exception', () async {
      final errorService = GithubUpdateService(
        client: MockClient((_) async => jsonResponse('{}', 500)),
        currentVersionProvider: () async => '1.0.0',
      );
      final offlineService = GithubUpdateService(
        client: MockClient(
          (_) async => throw const SocketException('No internet'),
        ),
        currentVersionProvider: () async => '1.0.0',
      );

      expect(await errorService.checkForUpdate(), isNull);
      expect(await offlineService.checkForUpdate(), isNull);
    });

    test('checkForUpdateOnce triggers only one request', () async {
      var calls = 0;
      final client = MockClient((_) async {
        calls++;
        return jsonResponse(releaseJson(tagName: 'v1.0.0', assets: const []));
      });
      final service = GithubUpdateService(
        client: client,
        currentVersionProvider: () async => '1.0.0',
      );

      await service.checkForUpdateOnce();
      await service.checkForUpdateOnce();
      expect(calls, 1);
    });
  });
}
