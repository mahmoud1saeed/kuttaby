import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/update/version_comparator.dart';

void main() {
  group('VersionComparator', () {
    test('strips leading v/V, whitespace, build, and prerelease metadata', () {
      expect(VersionComparator.normalize(' v1.2.3+4 '), '1.2.3');
      expect(VersionComparator.normalize('V2.0.0-beta.1'), '2.0.0');
    });

    test('detects newer semantic versions', () {
      expect(VersionComparator.isNewer('1.0.1', '1.0.0'), isTrue);
      expect(VersionComparator.isNewer('v1.2.0', '1.1.9'), isTrue);
      expect(VersionComparator.isNewer('2.0.0', '1.9.9'), isTrue);
      expect(VersionComparator.isNewer('1.1', '1.0.9'), isTrue);
    });

    test('returns false for equal or older versions', () {
      expect(VersionComparator.isNewer('1.0.0', '1.0.0'), isFalse);
      expect(VersionComparator.isNewer('v1.0.0+5', '1.0.0+2'), isFalse);
      expect(VersionComparator.isNewer('1.0', '1.0.0'), isFalse);
      expect(VersionComparator.isNewer('0.9.9', '1.0.0'), isFalse);
    });

    test('compare returns negative, zero, or positive ordering', () {
      expect(VersionComparator.compare('1.0.0', '1.0.1'), isNegative);
      expect(VersionComparator.compare('v1.0.0', '1.0.0'), 0);
      expect(VersionComparator.compare('1.1.0', '1.0.9'), isPositive);
    });
  });
}
