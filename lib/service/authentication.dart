




// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart'; 
// import 'package:shared_preferences/shared_preferences.dart';

// class AuthService {
//   static final _auth = FirebaseAuth.instance;
//   static final _firestore = FirebaseFirestore.instance;
  
   

//   static Future<UserCredential> loginWithEmail(String email, String password) async {
//     final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
//     await _saveLoginFlag(true);
//     return cred;
//   }

//   static Future<UserCredential> registerWithEmail(String email, String password) async {
//     final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
//     await _saveLoginFlag(true);
    
    
//     await _firestore.collection('users').doc(cred.user!.uid).set({
//       'hasSeenSocialFollow': false,
//     });

//     return cred;
//   }

//   static Future<void> logout() async {
//     await _auth.signOut();
//     await _saveLoginFlag(false);
//   }

//   static Future<void> _saveLoginFlag(bool v) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isLoggedIn', v);
//   }

//   static Future<bool> getLoginFlag() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getBool('isLoggedIn') ?? false;
//   }

//   static Future<void> setHasSeenSocialFollow(bool val) async {
//     final uid = _auth.currentUser !.uid;
//     await _firestore.collection('users').doc(uid).update({
//       'hasSeenSocialFollow': val,
//     });
//   }

//   static Future<bool> hasSeenSocialFollow() async {
//     final uid = _auth.currentUser ?.uid;
//     if (uid == null) return false;

//     DocumentSnapshot userDoc = await _firestore.collection('users').doc(uid).get();
//     if (userDoc.exists) {
//       return userDoc['hasSeenSocialFollow'] ?? false;
//     }
//     return false;
//   }

  
// }

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _firestore = FirebaseFirestore.instance;

  static Future<UserCredential> registerWithEmail(
    String name,
    String email,
    String password,
  ) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    // set display name
    await cred.user?.updateDisplayName(name);
    await cred.user?.reload(); // ensures currentUser.displayName is updated :contentReference[oaicite:2]{index=2}

    await _saveLoginFlag(true);
    await _firestore.collection('users').doc(cred.user!.uid).set({
      'hasSeenSocialFollow': false,
      'displayName': name, // optional mirror
    });
    return cred;
  }

  static Future<UserCredential> loginWithEmail(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
    await _saveLoginFlag(true);
    return cred;
  }

  static Future<void> logout() async {
    await _auth.signOut();
    await _saveLoginFlag(false);
  }

  static Future<void> _saveLoginFlag(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', value);
  }

  static Future<bool> getLoginFlag() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  static Future<void> setHasSeenSocialFollow(bool val) async {
    final uid = _auth.currentUser!.uid;
    await _firestore.collection('users').doc(uid).update({'hasSeenSocialFollow': val});
  }

  static Future<bool> hasSeenSocialFollow() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return false;
    final doc = await _firestore.collection('users').doc(uid).get();
    return doc.exists && doc.data()?['hasSeenSocialFollow'] != null
        ? doc.data()!['hasSeenSocialFollow'] as bool
        : false;
  }
}
