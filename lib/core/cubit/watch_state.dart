sealed class WatchState<T> {
  const WatchState();
}

final class WatchLoading<T> extends WatchState<T> {
  const WatchLoading();
}

final class WatchData<T> extends WatchState<T> {
  const WatchData(this.data);

  final T data;
}

final class WatchError<T> extends WatchState<T> {
  const WatchError();
}
