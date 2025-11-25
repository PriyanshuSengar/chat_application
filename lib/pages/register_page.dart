import 'package:chat_application/components/my_button.dart';
import 'package:chat_application/components/my_textfields.dart';
import 'package:flutter/material.dart';


// ignore: must_be_immutable
class RegisterPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmpassController = TextEditingController();
  void Function()? onTap;
  RegisterPage({super.key, required this.onTap});
  void Register() async{
  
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
            MyButton(text: "Register", onTap: Register),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account?  "),
                GestureDetector(
                  onTap: onTap,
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
