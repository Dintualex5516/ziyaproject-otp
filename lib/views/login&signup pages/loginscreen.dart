

import 'package:flutter/material.dart';
import 'package:ziyaproject/service/authentication.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ziyaproject/views/login&signup pages/socialmedia confirm.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Custom OTP section widget
class PhoneOTPSection extends StatefulWidget {
  final Function(bool) onVerified;
  const PhoneOTPSection({required this.onVerified, Key? key}) : super(key: key);
  @override _PhoneOTPSectionState createState() => _PhoneOTPSectionState();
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
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: Duration(seconds: 60),
      verificationCompleted: (cred) async {
        await FirebaseAuth.instance.signInWithCredential(cred);
        widget.onVerified(true);
      },
      verificationFailed: (FirebaseAuthException e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification failed: ${e.message}')));
        widget.onVerified(false);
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
        verificationId: verificationId!, smsCode: sms);
      await FirebaseAuth.instance.signInWithCredential(cred);
      widget.onVerified(true);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid OTP')));
      widget.onVerified(false);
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
        decoration: deco('Enter phone number (+country code)'),
        enabled: !otpSent,
      ),
      SizedBox(height: 12),
      if (!otpSent)
        ElevatedButton(
          style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,   // button fill color
    foregroundColor: Colors.white,  // text and icon color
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
    backgroundColor: Colors.blue,   // button fill color
    foregroundColor: Colors.white,  // text and icon color
  ),
          onPressed: loading ? null : verifyOTP,
          child: Text(loading ? 'Verifying...' : 'Verify'),
        ),
      ],
    ]);
  }
}

// Main LoginScreen
class LoginScreen extends StatefulWidget {
  @override _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pwd = TextEditingController();
  bool usingPhone = false;

  Future<void> login() async {
    try {
      UserCredential cred = await AuthService.loginWithEmail(_email.text.trim(), _pwd.text);
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(cred.user!.uid).get();
      if (userDoc.exists) {
        bool hasSeenSocialFollow = userDoc['hasSeenSocialFollow'] ?? false;
        if (!hasSeenSocialFollow) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SocialFollowPage(userId: cred.user!.uid)));
        } else {
          Navigator.pushReplacementNamed(context, '/home');
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: $e')));
    }
  }

  void _onPhoneVerified(bool ok) {
    if (ok) Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  void dispose() {
    _email.dispose();
    _pwd.dispose();
    super.dispose();
  }

  ButtonStyle blueWhiteStyle() => ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white);

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Text('Login',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 13, 71, 43))),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() => usingPhone = !usingPhone),
                  child: Text(usingPhone ? 'Sign in with email' : 'Sign in with phone number', style: TextStyle(color: Colors.blue)),
                ),
              ),
              if (!usingPhone) ...[
                TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 12),
                TextFormField(controller: _pwd, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(onPressed: () => Navigator.pushNamed(context, '/forgot-password'), child: const Text('Forgot Password?', style: TextStyle(color: Colors.blue))),
                ),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: login, style: blueWhiteStyle(), child: const Text('Login')),
              ] else ...[
                PhoneOTPSection(onVerified: _onPhoneVerified),
              ],
            ]),
          ),
          const SizedBox(height: 16),
          if (!usingPhone)
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text("Don't have an account? "),
              GestureDetector(onTap: () => Navigator.of(context).pushReplacementNamed('/signup'), child: const Text('Sign up', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))),
            ]),
        ]),
      )),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:ziyaproject/service/authentication.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:ziyaproject/views/login&signup pages/socialmedia confirm.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class PhoneOTPSection extends StatefulWidget {
//   final Function(bool success, String? uid) onVerified;
//   const PhoneOTPSection({required this.onVerified, Key? key}) : super(key: key);

//   @override
//   _PhoneOTPSectionState createState() => _PhoneOTPSectionState();
// }

// class _PhoneOTPSectionState extends State<PhoneOTPSection> {
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController otpController = TextEditingController();
//   bool otpSent = false, loading = false;
//   String? verificationId;

//   @override
//   void dispose() {
//     phoneController.dispose();
//     otpController.dispose();
//     super.dispose();
//   }

//   Future<void> sendOTP() async {
//     final phone = phoneController.text.trim();
//     if (phone.isEmpty) return;

//     setState(() => loading = true);

//     try {
//       final query = await FirebaseFirestore.instance
//           .collection('users')
//           .where('phone', isEqualTo: phone)
//           .limit(1)
//           .get();

//       if (query.docs.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('No account found for this phone number')),
//         );
//         setState(() => loading = false);
//         return;
//       }

//       await FirebaseAuth.instance.verifyPhoneNumber(
//         phoneNumber: phone,
//         timeout: Duration(seconds: 60),
//         verificationCompleted: (cred) async {
//           final userCred = await FirebaseAuth.instance.signInWithCredential(cred);
//           widget.onVerified(true, userCred.user?.uid);
//         },
//         verificationFailed: (FirebaseAuthException e) {
//           ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text('Verification failed: ${e.message}')));
//           widget.onVerified(false, null);
//         },
//         codeSent: (verId, _) {
//           setState(() {
//             verificationId = verId;
//             otpSent = true;
//           });
//         },
//         codeAutoRetrievalTimeout: (verId) {
//           verificationId = verId;
//         },
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('OTP sending failed: $e')));
//     }

//     setState(() => loading = false);
//   }

//   Future<void> verifyOTP() async {
//     final sms = otpController.text.trim();
//     if (verificationId == null || sms.isEmpty) return;

//     setState(() => loading = true);

//     try {
//       final cred = PhoneAuthProvider.credential(
//           verificationId: verificationId!, smsCode: sms);
//       final userCred = await FirebaseAuth.instance.signInWithCredential(cred);

//       final uid = userCred.user?.uid;
//       if (uid == null) throw Exception("User ID not found");

//       final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
//       if (!doc.exists) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Account data not found.')),
//         );
//         widget.onVerified(false, null);
//       } else {
//         widget.onVerified(true, uid);
//       }
//     } catch (_) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Invalid OTP')),
//       );
//       widget.onVerified(false, null);
//     }

//     setState(() => loading = false);
//   }

//   InputDecoration deco(String hint) => InputDecoration(
//         hintText: hint,
//         border: OutlineInputBorder(),
//         contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//       );

//   @override
//   Widget build(BuildContext context) {
//     return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
//       TextField(
//         controller: phoneController,
//         keyboardType: TextInputType.phone,
//         decoration: deco('Enter phone number (+country code)'),
//         enabled: !otpSent,
//       ),
//       SizedBox(height: 12),
//       if (!otpSent)
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue,
//             foregroundColor: Colors.white,
//           ),
//           onPressed: loading ? null : sendOTP,
//           child: Text(loading ? 'Sending...' : 'Send OTP'),
//         )
//       else ...[
//         TextField(
//           controller: otpController,
//           keyboardType: TextInputType.number,
//           decoration: deco('Enter OTP'),
//         ),
//         SizedBox(height: 12),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue,
//             foregroundColor: Colors.white,
//           ),
//           onPressed: loading ? null : verifyOTP,
//           child: Text(loading ? 'Verifying...' : 'Verify'),
//         ),
//       ],
//     ]);
//   }
// }

// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _email = TextEditingController();
//   final TextEditingController _pwd = TextEditingController();
//   bool usingPhone = false;

//   Future<void> login() async {
//     try {
//       UserCredential cred = await AuthService.loginWithEmail(_email.text.trim(), _pwd.text);
//       DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(cred.user!.uid).get();
//       if (userDoc.exists) {
//         bool hasSeenSocialFollow = userDoc['hasSeenSocialFollow'] ?? false;
//         if (!hasSeenSocialFollow) {
//           Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SocialFollowPage(userId: cred.user!.uid)));
//         } else {
//           Navigator.pushReplacementNamed(context, '/home');
//         }
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: $e')));
//     }
//   }

//   void _onPhoneVerified(bool success, String? uid) async {
//     if (success && uid != null) {
//       final hasSeenSocial = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(uid)
//           .get()
//           .then((doc) => doc['hasSeenSocialFollow'] ?? false);

//       if (!hasSeenSocial) {
//         Navigator.pushReplacementNamed(context, '/social-follow');
//       } else {
//         Navigator.pushReplacementNamed(context, '/home');
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _email.dispose();
//     _pwd.dispose();
//     super.dispose();
//   }

//   ButtonStyle blueWhiteStyle() => ElevatedButton.styleFrom(
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       );

//   @override
//   Widget build(BuildContext ctx) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Text('Login',
//                   style: TextStyle(
//                       fontSize: 30,
//                       fontWeight: FontWeight.bold,
//                       color: const Color.fromARGB(255, 13, 71, 43))),
//               const SizedBox(height: 24),
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(8),
//                     boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)]),
//                 child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: TextButton(
//                       onPressed: () => setState(() => usingPhone = !usingPhone),
//                       child: Text(
//                         usingPhone ? 'Sign in with email' : 'Sign in with phone number',
//                         style: TextStyle(color: Colors.blue),
//                       ),
//                     ),
//                   ),
//                   if (!usingPhone) ...[
//                     TextFormField(
//                       controller: _email,
//                       decoration: const InputDecoration(labelText: 'Email'),
//                       keyboardType: TextInputType.emailAddress,
//                     ),
//                     const SizedBox(height: 12),
//                     TextFormField(
//                       controller: _pwd,
//                       decoration: const InputDecoration(labelText: 'Password'),
//                       obscureText: true,
//                     ),
//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: TextButton(
//                           onPressed: () => Navigator.pushNamed(context, '/forgot-password'),
//                           child: const Text('Forgot Password?', style: TextStyle(color: Colors.blue))),
//                     ),
//                     const SizedBox(height: 20),
//                     ElevatedButton(onPressed: login, style: blueWhiteStyle(), child: const Text('Login')),
//                   ] else ...[
//                     PhoneOTPSection(onVerified: _onPhoneVerified),
//                   ],
//                 ]),
//               ),
//               const SizedBox(height: 16),
//               if (!usingPhone)
//                 Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//                   const Text("Don't have an account? "),
//                   GestureDetector(
//                       onTap: () => Navigator.of(context).pushReplacementNamed('/signup'),
//                       child: const Text('Sign up', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold))),
//                 ]),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
