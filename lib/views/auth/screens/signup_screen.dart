import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/common/widgets/loading.dart';
import 'package:task_management/presenters/bloc/auth/auth_bloc.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _fullName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 232, 231, 231),
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            height: 700,
            child: Card(
              elevation: 6,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              margin: EdgeInsets.symmetric(horizontal: 24),
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Create a new account',
                        style: TextStyle(fontSize: 20),
                      ),
                      SizedBox(height: 40),

                      // Email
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

                      // Full Name
                      TextFormField(
                        controller: _fullName,
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color.fromARGB(255, 245, 244, 244),
                          labelText: 'Full Name',
                          labelStyle: TextStyle(
                            color: Color(0xFF324646),
                            fontFamily: 'Roboto',
                          ),
                          prefixIcon: Icon(
                            Icons.person,
                            color: Color(0xFF324646),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Fullname';
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 16),

                      // Password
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
                      SizedBox(height: 40),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF324646),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: state is AuthLoadingState
                                  ? null
                                  : () {
                                      if (_formKey.currentState!.validate()) {
                                        Loading().show(context: context);
                                        context.read<AuthBloc>().add(
                                          AuthSignUpEvent(
                                            _emailController.text.trim(),
                                            _passwordController.text.trim(),
                                            _fullName.text.trim().elegent(),
                                          ),
                                        );
                                      }
                                    },
                              child: state is AuthLoadingState
                                  ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text(
                                      'Sign Up',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontFamily: 'Roboto',
                                        color: Colors.white,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.pop();
                            },
                            child: Text(
                              'Login',
                              style: TextStyle(
                                color: Color(0xFF324646),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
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
    );
  }
}
