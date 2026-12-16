import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthUnknown()) {
    _uidSubscription = _repository.watchSignedInUid().listen(_onUidChanged);
  }

  final AuthRepository _repository;
  late final StreamSubscription<String?> _uidSubscription;
  StreamSubscription<AppUser>? _profileSubscription;

  void _onUidChanged(String? uid) {
    _profileSubscription?.cancel();

    if (uid == null) {
      emit(const AuthUnauthenticated());
      return;
    }

    _profileSubscription = _repository.watchProfile(uid).listen(
          (user) => emit(AuthAuthenticated(user)),
          onError: (_) => emit(const AuthUnauthenticated()),
        );
  }

  Future<void> signOut() => _repository.signOut();

  @override
  Future<void> close() async {
    await _uidSubscription.cancel();
    await _profileSubscription?.cancel();
    return super.close();
  }
}
