import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/features/login/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.dio) : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  final Dio dio;

  void onLoginPressed(String name, String password) async {
    if (formKey.currentState?.validate() == true) {
      try {
        emit(LoginLoadingState());

        final response = await dio.post(
          'https://dummyjson.com/auth/login',
          data: {"username": name, "password": password, "expiresInMins": 30},
          options: Options(headers: {'Content-Type': 'application/json'}),
        );
        print(response.data);

        if (response.statusCode == 200) {
          final token = response.data['accessToken'];

          if (token != null) {
            final prefs = await SharedPreferences.getInstance();

            await prefs.setString('token', token.toString());
            await prefs.setString(
              'refreshToken',
              response.data['refreshToken']?.toString() ?? '',
            );
            await prefs.setString(
              'username',
              response.data['username']?.toString() ?? '',
            );

            emit(LoginSuccessState());
          } else {
            emit(LoginErrorState("AccessToken is null"));
          }
        }
      } on DioException catch (e) {
        emit(LoginErrorState(e.response?.data['message'] ?? "Login Error"));
      } catch (e) {
        emit(LoginErrorState(e.toString()));
      }
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    emit(LoginInitial());
  }

  bool isPasswordVisible = true;
  void changePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(LoginChangePasswordVisibilityState());
  }
}
