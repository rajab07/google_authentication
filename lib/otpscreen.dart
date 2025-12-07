import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_auth/homepage.dart';

class OTPScreen extends StatefulWidget {
  final String verificationid;

  OTPScreen({super.key, required this.verificationid});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  TextEditingController OTPController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Verify Your OTP"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
            child: TextField(
              controller: OTPController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Enter the 6-digit OTP",
                icon: Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                PhoneAuthCredential credential = PhoneAuthProvider.credential(
                  verificationId: widget.verificationid,
                  smsCode: OTPController.text.trim(),
                );

                await FirebaseAuth.instance.signInWithCredential(credential);
                Get.offAll(() => Homepage());
              } catch (ex) {
                Get.snackbar("Error", "Invalid OTP or expired. ${ex.toString()}");
              }
            },
            child: Text("Confirm OTP"),
          )
        ],
      ),
    );
  }
}
