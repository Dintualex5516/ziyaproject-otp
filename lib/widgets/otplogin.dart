
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PhoneOTPSection extends StatefulWidget {
  final Function(bool success, String? uid) onVerified;
  const PhoneOTPSection({required this.onVerified, Key? key}) : super(key: key);

  @override
  _PhoneOTPSectionState createState() => _PhoneOTPSectionState();
}

class _PhoneOTPSectionState extends State<PhoneOTPSection> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  bool otpSent = false, loading = false;
  String? verificationId;

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  Future<void> sendOTP() async {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) return;

    setState(() => loading = true);

    
    final query = await FirebaseFirestore.instance
        .collection('users')
        .where('phone', isEqualTo: phone)
        .limit(1)
        .get();

    if (query.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No account found for this phone number')),
      );
      setState(() => loading = false);
      return;
    }

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: Duration(seconds: 60),
      verificationCompleted: (cred) async {
        final userCred = await FirebaseAuth.instance.signInWithCredential(cred);
        widget.onVerified(true, userCred.user?.uid);
      },
      verificationFailed: (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification failed: ${e.message}')),
        );
        widget.onVerified(false, null);
      },
      codeSent: (verId, _) {
        setState(() {
          verificationId = verId;
          otpSent = true;
        });
      },
      codeAutoRetrievalTimeout: (verId) {
        verificationId = verId;
      },
    );

    setState(() => loading = false);
  }

  Future<void> verifyOTP() async {
    final sms = otpController.text.trim();
    if (verificationId == null || sms.isEmpty) return;

    setState(() => loading = true);

    try {
      final cred = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: sms,
      );
      final userCred = await FirebaseAuth.instance.signInWithCredential(cred);
      final uid = userCred.user?.uid;

      if (uid == null) throw Exception("No UID");

      widget.onVerified(true, uid);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid OTP')),
      );
      widget.onVerified(false, null);
    }

    setState(() => loading = false);
  }

  InputDecoration deco(String hint) => InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      );

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        controller: phoneController,
        keyboardType: TextInputType.phone,
        decoration: deco('Enter phone number (+91...)'),
        enabled: !otpSent,
      ),
      SizedBox(height: 12),
      if (!otpSent)
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          onPressed: loading ? null : sendOTP,
          child: Text(loading ? 'Sending...' : 'Send OTP'),
        )
      else ...[
        TextField(
          controller: otpController,
          keyboardType: TextInputType.number,
          decoration: deco('Enter OTP'),
        ),
        SizedBox(height: 12),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          onPressed: loading ? null : verifyOTP,
          child: Text(loading ? 'Verifying...' : 'Verify'),
        ),
      ],
    ]);
  }
}
