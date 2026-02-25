import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/routing/routes.dart';

import 'package:store_app/features/login/cubit/login_cubit.dart';
import 'package:store_app/features/login/cubit/login_state.dart';
import 'package:store_app/features/login/widgets/custom_ElevatedButton.dart';
import 'package:store_app/features/login/widgets/custom_form_field.dart';
import 'package:store_app/features/login/widgets/custom_text.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(Dio()),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Login Success")));

            Navigator.pushReplacementNamed(context, Routes.homeView);
          }
          if (state is LoginLoadingState) {}

          if (state is LoginErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          var cubit = LoginCubit.get(context);

          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Scaffold(
              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: cubit.formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 200,
                        width: 200,
                        child: Image.asset(
                          'assets/images/store-logo-black-and-white.png',
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      /// Email
                      CustomFormField(
                        controller: cubit.emailController,
                        obscureText: false,
                        hintText: 'Username',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your username';
                          }
                          return null;
                        },
                        suffixIcon: null,
                      ),

                      const SizedBox(height: 20),

                      /// Password
                      CustomFormField(
                        controller: cubit.passwordController,
                        obscureText: cubit.isPasswordVisible,
                        hintText: 'Password',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                        suffixIcon: IconButton(
                          onPressed: () {
                            cubit.changePasswordVisibility();
                          },
                          icon: Icon(
                            cubit.isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          'Forget your password?',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// Login Button
                      CustomElevatedButton(
                        text: state is LoginLoadingState
                            ? 'Loading...'
                            : 'Login',
                        onPressed: () {
                          cubit.onLoginPressed(
                            cubit.emailController.text,
                            cubit.passwordController.text,
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomText(
                        text1: 'Don’t have an account? ',
                        text2: 'Sign Up',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
