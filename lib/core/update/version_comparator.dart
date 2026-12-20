abstract final class VersionComparator {
  static String normalize(String raw) {
    final trimmed = raw.trim();
    final withoutPrefix = trimmed.replaceFirst(RegExp(r'^[vV]'), '');
    final withoutBuild = withoutPrefix.split('+').first;
    return withoutBuild.split('-').first.trim();
  }

  static List<int> _parseParts(String version) {
    final normalized = normalize(version);
    if (normalized.isEmpty) return const [];
    return normalized
        .split('.')
        .map((segment) => int.tryParse(segment) ?? 0)
        .toList();
  }

  static int compare(String a, String b) {
    final partsA = _parseParts(a);
    final partsB = _parseParts(b);
    final maxLen = partsA.length > partsB.length
        ? partsA.length
        : partsB.length;
    for (var i = 0; i < maxLen; i++) {
      final segA = i < partsA.length ? partsA[i] : 0;
      final segB = i < partsB.length ? partsB[i] : 0;
      if (segA != segB) return segA.compareTo(segB);
    }
    return 0;
  }

  static bool isNewer(String candidate, String current) =>
      compare(candidate, current) > 0;
}
