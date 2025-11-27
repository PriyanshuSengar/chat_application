import 'package:chat_application/Services/auth/auth_service.dart';
import 'package:chat_application/components/my_button.dart';
import 'package:chat_application/components/my_textfields.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class RegisterPage extends StatefulWidget {
  void Function()? onTap;
  RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passController = TextEditingController();

  final TextEditingController confirmpassController = TextEditingController();

  void Register(BuildContext context) async {
    final _auth = AuthService();
    if (passController.text == confirmpassController.text) {
      try {
        _auth.signupwithEmailPassward(
          emailController.text,
          passController.text,
        );
      } on FirebaseException catch (e) {
        showDialog(
          // ignore: use_build_context_synchronously
          context: context,
          builder: (context) => AlertDialog(title: Text(e.toString())),
        );
      }
    } else {
      showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (context) => AlertDialog(title: Text("Passward don't match")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.message,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 50),
            Text(
              "Let's create an account for you ",
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
                fontSize: 15,
              ),
            ),
            SizedBox(height: 25),
            MyTextField(
              hintText: "Email",
              obscuretext: false,
              controller: emailController,
            ),
            SizedBox(height: 15),
            MyTextField(
              hintText: "Passward",
              obscuretext: true,
              controller: passController,
            ),
            SizedBox(height: 15),
            MyTextField(
              hintText: " Confirm Passward",
              obscuretext: true,
              controller: confirmpassController,
            ),
            SizedBox(height: 15),
            MyButton(
              text: "Register",
              onTap: () {
                Register(context);
              },
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account?  "),
                GestureDetector(
                  onTap: widget.onTap,
                  child: Text(
                    "login",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
