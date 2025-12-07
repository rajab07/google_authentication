import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_auth/otpscreen.dart';

class Phone_Authentication extends StatefulWidget {
  const Phone_Authentication({super.key});

  @override
  State<Phone_Authentication> createState() => _Phone_AuthenticationState();
}

class _Phone_AuthenticationState extends State<Phone_Authentication> {
  TextEditingController phone_controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Phone Authentication"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: TextField(
              controller: phone_controller,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "Enter phone number (e.g. 3001234567)",
                prefixText: '+92 ', // For Pakistani format
                suffixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              String rawPhone = phone_controller.text.trim();
              String fullPhone = '+92' + rawPhone.replaceFirst(RegExp(r'^0'), '');

              await FirebaseAuth.instance.verifyPhoneNumber(
                phoneNumber: fullPhone,
                verificationCompleted: (PhoneAuthCredential credential) {},
                verificationFailed: (FirebaseAuthException ex) {
                  Get.snackbar("Error", ex.message ?? "Verification failed");
                },
                codeSent: (String verificationId, int? resendToken) {
                  Get.to(() => OTPScreen(verificationid: verificationId));
                },
                codeAutoRetrievalTimeout: (String verificationId) {},
              );
            },
            child: Text("Verify Number by OTP"),
          ),
        ],
      ),
    );
  }
}
