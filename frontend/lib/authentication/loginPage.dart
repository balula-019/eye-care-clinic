import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState () => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obsecurePassword = true;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = SizedBox(height: 12.0,);
    return Scaffold(
        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Login"),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                              labelText: 'email',
                              border: OutlineInputBorder()
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Enter email address';
                            }
                            final emailRegex = RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            );
                            if (!emailRegex.hasMatch(value)) {
                              return 'Invalid email address';
                            }
                            return null;
                          }
                        ),
                        height,
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obsecurePassword,
                          decoration: InputDecoration(
                              labelText: 'Password',
                              border: OutlineInputBorder(),
                              suffixIcon: IconButton(
                                  icon: Icon(
                                    _obsecurePassword ? Icons.visibility : Icons.visibility_off,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () => setState(() => _obsecurePassword = !_obsecurePassword)
                              ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                            },
                        ),
                        SizedBox(
                          height: 32,
                        ),
                        ElevatedButton(
                            onPressed: () {},
                            child: Text('Login', style: TextStyle(fontSize: 20),)
                        ),
                      //   Continue with google or github
                        height,
                        ElevatedButton(
                            onPressed: () {},
                            child: Text('Continue with Google', style: TextStyle(fontSize: 20),)
                        ),
                        height,
                        ElevatedButton(
                            onPressed: () {},
                            child: Text('Continue with Github', style: TextStyle(fontSize: 20),),
                        )
                      ],
                    ),
                  ),
                ]
            )
        )
    );
  }
}