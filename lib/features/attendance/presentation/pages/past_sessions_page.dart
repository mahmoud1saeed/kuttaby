import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/past_sessions_cubit.dart';
import '../cubit/past_sessions_state.dart';
import '../widgets/past_session_card.dart';

class PastSessionsPage extends StatelessWidget {
  const PastSessionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سجل الحصص السابقة')),
      body: BlocBuilder<PastSessionsCubit, PastSessionsState>(
        builder: (context, state) {
          if (state.status == PastSessionsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == PastSessionsStatus.error) {
            return Center(
              child: Text(state.errorMessage ?? 'تعذر تحميل الحصص السابقة'),
            );
          }
          if (state.sessions.isEmpty) {
            return const Center(
              child: Text('لا توجد حصص مسجلة لهذا الموعد بعد.'),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.sessions.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, index) {
              final session = state.sessions[index];
              return PastSessionCard(
                session: session,
                onTap: () => context.pop(session.date),
              );
            },
          );
        },
      ),
    );
  }
}
