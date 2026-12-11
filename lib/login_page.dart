import 'package:flutter/material.dart';
import 'package:ae2_application/data_handling/authentication.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
  //Creates the state for the login page.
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
      appBar: AppBar(title: Text(_loginOption ? 'Login' : 'Sign Up')),
      //Making the app bar title change with the option selected.
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Image(
              image: AssetImage('assets/Studdy.png'),
              excludeFromSemantics: true,
            ),
            //Adds the logo image to the login page.
            SizedBox(
              //Creates a button so the user can toggle between signing up and logging in.
              width: 350,
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Login')),
                  //Creates the button segment for logging in.
                  ButtonSegment(value: false, label: Text('Sign Up')),
                  //Creates the button segment for signing up.
                ],
                selected: {_loginOption},
                //Shows which of the two buttons is selected.
                onSelectionChanged: (newSelection) {
                  setState(() => _loginOption = newSelection.first);
                },
              ),
            ),
            //Text field for the email input.
            TextField(
              //Creates a text field where the user can input their email.
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                //Outlines the input box to make it look nicer.
              ),
            ),
            //Text field for the password input.
            TextField(
              //Creates a text field where the user can input their password.
              controller: _passwordController,
              //Hiding the input text unless the Show Password box is checked.
              obscureText: !_showPassword,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                //Outlines the input box to make it look nicer.
              ),
            ),
            //Creating a row to center the checkbox and text.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Checkbox to show the password input text.
                Checkbox(
                  value: _showPassword,
                  semanticLabel: "Show Password, not checked",
                  onChanged: (newValue) {
                    setState(() => _showPassword = newValue ?? false);
                  },
                ),
                //Text next to the checkbox.
                const Text('Show Password'),
              ],
            ),
            ElevatedButton(
              //Creates a submit button that sends the user through Firebase Authentication.
              onPressed: () async {
                try {
                  //Tries to log the user in with their email and password.
                  if (_loginOption) {
                    await signIn(
                      _emailController.text,
                      _passwordController.text,
                    );
                  } else {
                    await signUp(
                      //Tries to sign the user up.
                      _emailController.text,
                      _passwordController.text,
                    );
                  }
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                  //Shows an error if the user can't log in or sign up.
                }
              },
              child: const Text('Submit'),
              //Displays "Submit" on the button.
            ),
          ],
        ),
      ),
    );
  }
}
