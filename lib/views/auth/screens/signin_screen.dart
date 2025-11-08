import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/common/utils.dart';
import 'package:task_management/common/widgets/loading.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/presenters/bloc/auth/auth_bloc.dart';

class SigninScreen extends StatelessWidget {
  SigninScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccessState) {
          Loading().hide(context: context);
          Utils.snackBar(context, state.message);
          context.go(
            GetIt.I.get<MainUser>().profile.role == 'manager'
                ? "/manager"
                : '/employee',
          );
        } else if (state is AuthFailureState) {
          Utils.snackBar(context, state.error, isError: true);
        }
      },
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 232, 231, 231),
        body: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              height: 650,
              child: Card(
                elevation: 6,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: Padding(
                  padding: const EdgeInsets.all(28.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Login to your account',
                          style: TextStyle(fontSize: 20),
                        ),
                        const SizedBox(height: 60),

                        TextFormField(
                          controller: _emailController,
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            color: Colors.black,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color.fromARGB(255, 245, 244, 244),
                            labelText: 'Email',
                            labelStyle: TextStyle(
                              color: Color(0xFF324646),
                              fontFamily: 'Roboto',
                            ),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: Color(0xFF324646),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!value.contains('@')) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            color: Colors.black,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color.fromARGB(255, 245, 244, 244),
                            labelText: 'Password',
                            labelStyle: TextStyle(
                              color: Color(0xFF324646),
                              fontFamily: 'Roboto',
                            ),
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: Color(0xFF324646),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) =>
                              //         ForgotPasswordScreen(),
                              //   ),
                              // );
                            },
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: Color(0xFF324646),
                                fontFamily: 'Roboto',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 60),

                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF324646),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                Loading().show(context: context);
                                context.read<AuthBloc>().add(
                                  AuthLoginEvent(
                                    _emailController.text.trim(),
                                    _passwordController.text.trim(),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: 'Bungee',
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account yet? ",
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.push('/auth/signup');
                              },
                              child: Text(
                                'Sign Up',
                                style: TextStyle(
                                  color: Color(0xFF324646),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Bungee',
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
