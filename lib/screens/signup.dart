import 'package:flutter/material.dart';
import 'package:tinggit/screens/text_field.dart';

import 'button.dart';
import 'loginscreen.dart';
// Assuming you have a login page, import it here.
// import 'package:tinggit/screens/login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameTextController = TextEditingController();
  final emailTextController = TextEditingController();
  final passwordTextController = TextEditingController();
  final confirmPasswordTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize WebView related setup if needed
  }

  @override
  void dispose() {
    nameTextController.dispose();
    emailTextController.dispose();
    passwordTextController.dispose();
    confirmPasswordTextController.dispose();
    super.dispose();
  }

  void _signup() {
    // Implement signup logic here
    final name = nameTextController.text;
    final email = emailTextController.text;
    final password = passwordTextController.text;
    final confirmPassword = confirmPasswordTextController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill out all fields')),
      );
      return;
    }

    if (password != confirmPassword) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    // Proceed with signup
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 1),
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(3),
                    child: Image.asset(
                      "assets/images/logo.png",
                      width: 300, // Adjust the width to a reasonable size
                      height: 200, // Adjust the height to a reasonable size
                    ),
                  ),
                ),
                SizedBox(height: 1),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Every interaction is an opportunity to create ",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.black, // Ensure the text color is set
                        ),
                      ),
                      TextSpan(
                        text: "something remarkable",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.black, // Ensure the text color is set
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                // Adding a row with an icon and a line
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 200,
                      child: Divider(
                        color: Colors.black54,
                        thickness: 2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Got an account?",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(width: 2), // Adjust the spacing as needed
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(), // Assuming you have a LoginPage
                          ),
                        );
                      },
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  child: Center(
                    child: Text(
                      "Create an account",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                MyTextField(
                  controller: nameTextController,
                  hintText: 'Name',
                  obscureText: false,
                ),
                SizedBox(height: 15),
                MyTextField(
                  controller: emailTextController,
                  hintText: 'Email',
                  obscureText: false,
                ),
                SizedBox(height: 15),
                MyTextField(
                  controller: passwordTextController,
                  hintText: 'Password',
                  obscureText: true,
                ),
                SizedBox(height: 15),
                MyTextField(
                  controller: confirmPasswordTextController,
                  hintText: 'Confirm Password',
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                // SSO Login button
                MyButton(
                  onTap: () {},
                  text: 'Submit',
                ),
                SizedBox(height: 15),
                Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.circle, size: 12, color: Colors.blue),
                        SizedBox(width: 10),
                        Text('Password length matters, atleast 8 characters', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.circle, size: 12, color: Colors.blue),
                        SizedBox(width: 10),
                        Text('Add some confusion, include special characters and/or numbers', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.circle, size: 12, color: Colors.blue),
                        SizedBox(width: 10),
                        Text('Dont only play small ball, atleast one uppercase characters', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.circle, size: 12, color: Colors.blue),
                        SizedBox(width: 10),
                        Text('Dont go all big either, atleast one lowercase character', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  child: Center(

                    child: Text(
                      "By creating an account, I accept Tingg's",
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(width: 0),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ));
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 17,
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
    );
  }
}