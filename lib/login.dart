import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_auth/homepage.dart';
import 'package:google_auth/phoneauth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  const Login({super.key});
   
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isloading=false;
  void login() async {
    String webClientId="875913405807-n2h5g7b7q4704nb0c3hg3sm3838osfob.apps.googleusercontent.com";
    try{
  GoogleSignIn signin=GoogleSignIn.instance;
  await signin.initialize(serverClientId: webClientId);
  GoogleSignInAccount account=await signin.authenticate();
  GoogleSignInAuthentication googleAuth= account.authentication;
  final credential= GoogleAuthProvider.credential(
    idToken: googleAuth.idToken,
  );
  setState(() {
    isloading=true;
  });



 await FirebaseAuth.instance.signInWithCredential(credential);
 Get.to(()=>Homepage());
 }catch(e){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
 }finally{
  isloading=false;
 }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(
        title: Text("Login Page"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(100.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: (() => login()), 
              child: Text("SignIn with Google")
            ),
            SizedBox(height: 20,),
            ElevatedButton(
                onPressed: (() =>Phone_Authentication()), 
                child: Text("SignIn with Number")
              ),
          ],
        ),
      )
    );
  }
}
