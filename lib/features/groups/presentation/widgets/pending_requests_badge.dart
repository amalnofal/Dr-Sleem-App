import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubit/watch_cubit.dart';
import '../../../../core/cubit/watch_state.dart';
import '../../domain/repositories/groups_repository.dart';

class PendingRequestsBadge extends StatelessWidget {
  const PendingRequestsBadge({super.key, required this.groupId});

  final String groupId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WatchCubit<int>(
        context.read<GroupsRepository>().watchPendingCount(groupId),
      ),
      child: BlocBuilder<WatchCubit<int>, WatchState<int>>(
        builder: (context, state) {
          final count = switch (state) {
            WatchData<int>(:final data) => data,
            _ => 0,
          };
          if (count == 0) return const SizedBox.shrink();

          return Badge.count(
            count: count,
            child: const Icon(Icons.person_add_alt_outlined),
          );
        },
      ),
    );
  }
}
