import 'package:bussiness_code/data/models/user_model.dart';
import 'package:equatable/equatable.dart';

class AuthState extends Equatable {
  final UserModel? user;
  final String? error;
  final bool loading;

  const AuthState({this.user, this.error, this.loading = false});

  AuthState copyWith({UserModel? user, String? error, bool? loading}) {
    return AuthState(
      user: user ?? this.user,
      error: error,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props => [user, error, loading];
}