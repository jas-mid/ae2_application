import 'package:flutter/material.dart';
import 'package:ae2_application/main.dart';
import 'package:ae2_application/data_handling/authentication.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showPassword = false;
  bool _loginOption = true;

  //Creating a disposal method so controllers close with the page.
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Making the app bar title change with option selected.
      appBar: AppBar(title: Text(_loginOption ? 'Login' : 'Sign Up')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 350,
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Login')),
                  ButtonSegment(value: false, label: Text('Sign Up')),
                ],
                selected: {_loginOption},
                onSelectionChanged: (newSelection) {
                  setState(() => _loginOption = newSelection.first);
                },
              ),
            ),
            //Text field for the email input.
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            //Text field for the password input.
            TextField(
              controller: _passwordController,
              //Hiding the input text unless the show box is checked.
              obscureText: !_showPassword,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            //Creating a row to center the checkbox and text.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Checkbox to show the password input text.
                Checkbox(
                  value: _showPassword,
                  onChanged: (newValue) {
                    setState(() => _showPassword = newValue ?? false);
                  },
                ),
                //Text next to the checkbox.
                const Text('Show Password'),
              ],
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  if (_loginOption) {
                    await signIn(
                      _emailController.text,
                      _passwordController.text,
                    );
                  } else {
                    await signUp(
                      _emailController.text,
                      _passwordController.text,
                    );
                  }
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                }
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
