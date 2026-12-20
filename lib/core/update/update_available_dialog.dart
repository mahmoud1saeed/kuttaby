import 'package:flutter/material.dart';

import 'app_update_info.dart';
import 'github_update_service.dart';

class UpdateAvailableDialog extends StatefulWidget {
  const UpdateAvailableDialog({
    required this.info,
    required this.service,
    super.key,
  });

  final AppUpdateInfo info;
  final GithubUpdateService service;

  static Future<void> show(
    BuildContext context, {
    required AppUpdateInfo info,
    required GithubUpdateService service,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => UpdateAvailableDialog(info: info, service: service),
    );
  }

  @override
  State<UpdateAvailableDialog> createState() => _UpdateAvailableDialogState();
}

class _UpdateAvailableDialogState extends State<UpdateAvailableDialog> {
  bool _isDownloading = false;
  double? _progress;
  String? _errorMessage;

  Future<void> _startUpdate() async {
    setState(() {
      _isDownloading = true;
      _progress = null;
      _errorMessage = null;
    });
    final error = await widget.service.downloadAndInstall(
      widget.info,
      onProgress: (value) {
        if (!mounted) return;
        setState(() => _progress = value);
      },
    );
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _isDownloading = false;
        _errorMessage = error;
      });
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notes = widget.info.releaseNotes.isEmpty
        ? 'تحسينات وإصلاحات عامة.'
        : widget.info.releaseNotes;
    final progressValue = _progress;
    final progressLabel = progressValue == null
        ? 'جاري التحميل...'
        : 'جاري التحميل... ${(progressValue * 100).round()}%';

    return PopScope(
      canPop: !_isDownloading,
      child: AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.system_update_rounded,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 8),
            const Expanded(child: Text('تحديث جديد متاح')),
          ],
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 280),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الإصدار ${widget.info.version}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text('ما الجديد:', style: theme.textTheme.labelLarge),
                const SizedBox(height: 4),
                Text(notes, style: theme.textTheme.bodyMedium),
                if (_isDownloading) ...[
                  const SizedBox(height: 16),
                  LinearProgressIndicator(value: progressValue),
                  const SizedBox(height: 8),
                  Text(progressLabel, style: theme.textTheme.bodySmall),
                ],
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorMessage!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isDownloading
                ? null
                : () => Navigator.of(context).pop(),
            child: const Text('لاحقاً'),
          ),
          FilledButton(
            onPressed: _isDownloading ? null : _startUpdate,
            child: const Text('تحديث الآن'),
          ),
        ],
      ),
    );
  }
}
