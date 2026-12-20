import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/schedule.dart';
import '../cubit/schedules_cubit.dart';
import '../cubit/schedules_state.dart';
import '../widgets/schedule_card.dart';
import '../widgets/schedule_form_sheet.dart';

class SchedulesPage extends StatelessWidget {
  const SchedulesPage({super.key});

  Future<void> _openForm(BuildContext context, [Schedule? schedule]) async {
    final cubit = context.read<SchedulesCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ScheduleFormSheet(
        initialSchedule: schedule,
        onSubmit:
            ({
              required name,
              required category,
              required days,
              required startTime,
              required endTime,
              description,
            }) {
              if (schedule == null) {
                return cubit.createSchedule(
                  name: name,
                  category: category,
                  days: days,
                  startTime: startTime,
                  endTime: endTime,
                  description: description,
                );
              }
              return cubit.updateSchedule(
                schedule.copyWith(
                  name: name,
                  category: category,
                  days: days,
                  startTime: startTime,
                  endTime: endTime,
                  description: description,
                ),
              );
            },
      ),
    );
  }

  Future<void> _confirmToggle(BuildContext context, Schedule schedule) async {
    final action = schedule.isActive ? 'إيقاف' : 'تفعيل';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('$action الموعد'),
        content: Text(
          schedule.isActive
              ? 'سيتم إيقاف "${schedule.name}" دون حذف أي سجلات تاريخية.'
              : 'هل تريد إعادة تفعيل "${schedule.name}"؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<SchedulesCubit>().toggleActive(schedule);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المواعيد والحلقات')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: const Text('إضافة موعد'),
      ),
      body: BlocBuilder<SchedulesCubit, SchedulesState>(
        builder: (context, state) {
          if (state.status == SchedulesStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == SchedulesStatus.error) {
            return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
          }
          if (state.schedules.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'لا توجد مواعيد حتى الآن. اضغط "إضافة موعد" للبدء.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () => context.read<SchedulesCubit>().loadSchedules(),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              itemCount: state.schedules.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final schedule = state.schedules[index];
                return ScheduleCard(
                  schedule: schedule,
                  onEdit: () => _openForm(context, schedule),
                  onToggleActive: () => _confirmToggle(context, schedule),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
