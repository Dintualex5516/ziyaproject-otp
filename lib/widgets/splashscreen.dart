import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ziyaproject/service/authentication.dart';
import 'package:ziyaproject/views/login&signup pages/loginscreen.dart';
import 'package:ziyaproject/views/homescreen/home.dart';
import 'package:ziyaproject/views/login&signup pages/socialmedia confirm.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    _animation = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(Duration(seconds: 2));

    final isLoggedIn = await AuthService.getLoginFlag();
    final user = FirebaseAuth.instance.currentUser;

    if (!isLoggedIn || user == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    } else {
      final hasSeenSocial = await AuthService.hasSeenSocialFollow();
      if (!hasSeenSocial) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => SocialFollowPage(userId: user.uid)),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Image.asset(
            'assets/images/pul.jpeg',
            width: 120,
            height: 120,
          ),
        ),
      ),
    );
  }
}
