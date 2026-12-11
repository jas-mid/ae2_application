import 'package:flutter/material.dart';
import 'package:ae2_application/data_handling/authentication.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
  //creates state for the log in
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
      appBar:  AppBar(title: Text(_loginOption ? 'Login' : 'Sign Up'),),
      //Making the app bar title change with option selected.
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Image(image: AssetImage('assets/Studdy.png'),excludeFromSemantics: true),
            //adds an image of the logo to the log in page
            SizedBox(
              //creates a button for the user to be bale to toggle between siging up and logging in
              width: 350,
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Login')),
                  //creates the segment of the button for logging in
                  ButtonSegment(value: false, label: Text('Sign Up')),
                  //creates the segment of the button for signing up
                ],
                selected: {_loginOption},
                //shows whichever one is selected of the two buttons
                onSelectionChanged: (newSelection) {
                  setState(() => _loginOption = newSelection.first);
                },
              ),
            ),
            //Text field for the email input.
            TextField(
              //creates a text field where the user can input their email
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                //outlines the border of it to make it look nicer
              ),
            ),
            //Text field for the password input.
            TextField(
              //creates a text field where the user cna input their password
              controller: _passwordController,
              //Hiding the input text unless the show box is checked.
              obscureText: !_showPassword,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                //outlines the input box to make it look nicer
              ),
            ),
            //Creating a row to center the checkbox and text.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Checkbox to show the password input text.
                Checkbox(
                  value: _showPassword,
                  semanticLabel:"Show Password, not checked" ,
                  onChanged: (newValue) {
                    setState(() => _showPassword = newValue ?? false);
                  },
                ),
                //Text next to the checkbox.
                const Text('Show Password'),
              ],
            ),
            ElevatedButton(
              //creates a submit button where the user goes through firebase authentication
              onPressed: () async {
                try {
                  //tries to see if a user can log in with their email and password
                  if (_loginOption) {
                    await signIn(
                      _emailController.text,
                      _passwordController.text,
                    );
                  } else {
                    await signUp(
                      //tries to see if a user can sign up
                      _emailController.text,
                      _passwordController.text,
                    );
                  }
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                      //throws an error if a user cant sign up
                }
              },
              child: const Text('Submit'),
              //displays the submit on the button
            ),
          ],
        ),
      ),
    );
  }
}
