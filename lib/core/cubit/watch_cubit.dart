import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'watch_state.dart';

class WatchCubit<T> extends Cubit<WatchState<T>> {
  WatchCubit(Stream<T> stream) : super(const WatchLoading()) {
    _subscription = stream.listen(
      (data) => emit(WatchData(data)),
      onError: (_) => emit(const WatchError()),
    );
  }

  late final StreamSubscription<T> _subscription;

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
