import 'package:flutter/material.dart';

import '../di/injection_container.dart';
import 'github_update_service.dart';
import 'update_available_dialog.dart';

class UpdateCheckTile extends StatefulWidget {
  const UpdateCheckTile({this.service, super.key});

  final GithubUpdateService? service;

  @override
  State<UpdateCheckTile> createState() => _UpdateCheckTileState();
}

class _UpdateCheckTileState extends State<UpdateCheckTile> {
  late final GithubUpdateService _service =
      widget.service ?? sl<GithubUpdateService>();
  String? _currentVersion;
  bool _isChecking = false;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final version = await _service.getCurrentVersion();
      if (!mounted) return;
      setState(() => _currentVersion = version);
    } catch (_) {
      if (!mounted) return;
      setState(() => _currentVersion = null);
    }
  }

  Future<void> _checkForUpdates() async {
    if (_isChecking) return;
    setState(() => _isChecking = true);
    final info = await _service.checkForUpdate();
    if (!mounted) return;
    setState(() => _isChecking = false);

    if (info != null) {
      await UpdateAvailableDialog.show(context, info: info, service: _service);
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('أنت تستخدم أحدث إصدار')));
  }

  @override
  Widget build(BuildContext context) {
    final subtitle = _currentVersion == null
        ? 'التحقق من وجود إصدار جديد'
        : 'الإصدار الحالي: $_currentVersion';

    return Card(
      child: ListTile(
        minTileHeight: 56,
        leading: const Icon(Icons.system_update_outlined),
        title: const Text('التحقق من التحديثات'),
        subtitle: Text(subtitle),
        trailing: _isChecking
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.chevron_left_rounded),
        onTap: _isChecking ? null : _checkForUpdates,
      ),
    );
  }
}
