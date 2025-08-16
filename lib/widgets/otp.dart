import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PhoneOtpVerificationField extends StatefulWidget {
  final TextEditingController phoneController;
  final Function(bool verified) onVerified;

  const PhoneOtpVerificationField({
    required this.phoneController,
    required this.onVerified,
    Key? key,
  }) : super(key: key);

  @override
  State<PhoneOtpVerificationField> createState() => _PhoneOtpVerificationFieldState();
}

class _PhoneOtpVerificationFieldState extends State<PhoneOtpVerificationField> {
  bool showOtpField = false;
  String? _verificationId;
  final TextEditingController _otpController = TextEditingController();

  InputDecoration _inputDecoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 12, color: Colors.grey[400]),
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.blueAccent, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    );
  }

  Widget _fieldLabel(String label) => Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
        ),
      );

  Future<void> _startPhoneVerification() async {
    final phone = widget.phoneController.text.trim();

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (PhoneAuthCredential credential) async {
     
      },
      verificationFailed: (FirebaseAuthException e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Verification failed: ${e.message}")),
        );
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          _verificationId = verificationId;
          showOtpField = true;
        });
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> _verifyOtpCode() async {
    final otp = _otpController.text.trim();
    if (_verificationId == null || otp.isEmpty) return;

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("OTP Verified Successfully")));
      widget.onVerified(true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid OTP")));
      widget.onVerified(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _fieldLabel('Mobile Number'),
      TextFormField(
        controller: widget.phoneController,
        keyboardType: TextInputType.phone,
        decoration: _inputDecoration(
          'Enter mobile number',
          suffixIcon: IconButton(
            icon: Icon(Icons.lock_clock, color: Colors.blue),
            onPressed: _startPhoneVerification,
          ),
        ),
        validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
      ),
      SizedBox(height: 12),
      if (showOtpField) ...[
        _fieldLabel('Enter OTP'),
        TextFormField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration(
            'Enter OTP',
            suffixIcon: IconButton(
              icon: Icon(Icons.verified, color: Colors.green),
              onPressed: _verifyOtpCode,
            ),
          ),
        ),
        SizedBox(height: 12),
      ]
    ]);
  }
}
