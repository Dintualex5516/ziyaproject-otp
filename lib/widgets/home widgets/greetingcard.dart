import 'package:flutter/material.dart';

class GreetingCard extends StatelessWidget {
  final String userName;

  const GreetingCard({
    Key? key,
    required this.userName,
  }) : super(key: key);

  String _greetingText() {
    final hour = DateTime.now().hour; 
    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else if (hour < 21) {
      return 'Good Evening';
    } else {
      return 'Hello'; 
    }
  }

  @override
  Widget build(BuildContext context) {
    final greet = _greetingText();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFB2FF59), 
              Color(0xFFFFFFFF), 
            ],
          ),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Text(
          '$greet, $userName',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.grey, 
          ),
        ),
      ),
    );
  }
}
