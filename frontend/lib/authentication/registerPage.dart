import 'package:flutter/material.dart';
import '../authentication/loginPage.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool _obsecurePassword = true;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _contactsController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    final height = SizedBox(height: 12.0,);
    return Scaffold(
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Sing up"),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'First Name',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your first name';
                      }
                      return null;
                    }
                  ),
                  height,
                  TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Last Name',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter';
                      }
                      return null;
                    }
                  ),
                  height,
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
                    },
                  ),
                  height,
                  TextFormField(
                    controller: _contactsController,
                    decoration: const InputDecoration(
                      labelText: 'Contacts',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your contacts';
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
                      onPressed: () => setState(() => _obsecurePassword = !_obsecurePassword
                      ))
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                      }
                  ),
                  height,
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _obsecurePassword,
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      border: OutlineInputBorder(),
                      suffixIcon: IconButton(
                          icon: Icon(
                            _obsecurePassword ? Icons.visibility : Icons.visibility_off,
                            color: Colors.grey,
                            ),
                          onPressed: () => setState(() => _obsecurePassword = !_obsecurePassword)
                      )
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                      }
                  ),
                  SizedBox(
                    height: 32,
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Sign up', style: TextStyle(fontSize: 20),)
                  ),
                  height,
                //   Sign up with google button
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Sign up with Google', style: TextStyle(fontSize: 20),)
                  ),
                  height,
                //   Sign up with github button
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Sign up with Github', style: TextStyle(fontSize: 20),)
                  ),
                  height,
                //   Text button to login page
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account?', style: TextStyle(fontSize: 14),),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => LoginPage()),
                          );
                        },
                        child: Text('Login')
                      )
                    ]
                  )
                ],
              )
            )
          ]
        )
      )
    );
  }
}