import 'package:chat_application/auth/login_or_register.dart';
import 'package:chat_application/pages/home_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart'; 

class AuthGate extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    body: StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder: (context,snapshot){
      if(snapshot.hasData){
        return  HomePage();
      }
      else{
        return LoginorRegister();
      }
    }),
  );
  }
  
}