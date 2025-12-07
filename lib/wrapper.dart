import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_auth/homepage.dart';
import 'package:google_auth/login.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        
        stream: FirebaseAuth.instance.authStateChanges(), 
        
        builder: (context, snapshot){
          if(snapshot.hasData){
            return Homepage();
          }else{
            return Login();
          }
        }
        
        ),
    );
  }
}