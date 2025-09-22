import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  void login(String username, String password) async {
    emit(LoginLoading());

    await Future.delayed(Duration(seconds: 2)); // fake API call

    if (username == "admin" && password == "1234") {
      emit(LoginSuccess());
    } else {
      emit(LoginFailure("Invalid username or password"));
    }
  }
}
