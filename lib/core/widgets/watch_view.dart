import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/app_localizations.dart';
import '../cubit/watch_cubit.dart';
import '../cubit/watch_state.dart';

class WatchView<T> extends StatelessWidget {
  const WatchView({super.key, required this.builder});

  final Widget Function(BuildContext context, T data) builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchCubit<T>, WatchState<T>>(
      builder: (context, state) => switch (state) {
        WatchLoading<T>() => const Center(child: CircularProgressIndicator()),
        WatchError<T>() => Center(
            child: Text(AppLocalizations.of(context).errorUnknown),
          ),
        WatchData<T>(:final data) => builder(context, data),
      },
    );
  }
}
