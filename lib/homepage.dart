import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
   Homepage({super.key});
 final User=FirebaseAuth.instance.currentUser;

 void signout() async{
  await FirebaseAuth.instance.signOut();
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("HomePage"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("${User!.email}"),
      ),
      floatingActionButton: FloatingActionButton(
        
      onPressed:(()=>signout()),
      child: Icon(Icons.login_rounded),
      ),
    );
    
  }
}