import 'package:bussiness_code/data/hive_boxes.dart';
import 'package:bussiness_code/data/models/user_model.dart';
import 'package:bussiness_code/helper/shared_prefs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<SignUpRequested>(_onSignUpRequested);
    on<SignInRequested>(_onSignInRequested);
    on<SignOutRequested>(_onSignOutRequested);
  }

  Future<void> _onSignUpRequested(
      SignUpRequested event, Emitter<AuthState> emit) async {
    emit(state.copyWith(loading: true));

    final usersBox = HiveBoxes.getUsersBox();

    final existingUser = usersBox.values.firstWhere(
          (user) => user.email == event.email,
      orElse: () => UserModel(
        firstName: '',
        lastName: '',
        email: '',
        password: '',
      ),
    );

    if (existingUser.email.isNotEmpty) {
      emit(state.copyWith(
          error: 'User already exists with this email', loading: false));
      return;
    }

    final newUser = UserModel(
      firstName: event.firstName,
      lastName: event.secondName,
      email: event.email,
      password: event.password,
    );
    await usersBox.add(newUser);

    emit(state.copyWith(user: newUser, loading: false));
  }

  Future<void> _onSignInRequested(
      SignInRequested event, Emitter<AuthState> emit) async {
    emit(state.copyWith(loading: true));

    final usersBox = HiveBoxes.getUsersBox();
    final user = usersBox.values.firstWhere(
          (u) => u.email == event.email && u.password == event.password,
      orElse: () => UserModel(
        firstName: '',
        lastName: '',
        email: '',
        password: '',
      ),
    );

    if (user.email.isEmpty) {
      emit(state.copyWith(error: 'Invalid credentials', loading: false));
    } else {
      await SharedPrefsHelper.saveUser(name: user.firstName, email: user.email);
      emit(state.copyWith(user: user, loading: false, error: null));
    }
  }

  void _onSignOutRequested(
      SignOutRequested event, Emitter<AuthState> emit) async {
    emit(const AuthState(user: null));
  }
}