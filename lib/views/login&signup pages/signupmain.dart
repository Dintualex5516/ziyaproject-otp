

import 'package:flutter/material.dart';
import 'package:ziyaproject/service/authentication.dart';
import 'package:ziyaproject/views/login&signup pages/signupscreen.dart'; 

class SignupInitialPage extends StatefulWidget {
  @override
  _SignupInitialPageState createState() => _SignupInitialPageState();
}

class _SignupInitialPageState extends State<SignupInitialPage> {
  final _formKey = GlobalKey<FormState>();
  final _user = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _showPwd = false, _showConfirm = false;
  bool _isLoading = false;

  Future<void> _onSignup() async {
    if (!_formKey.currentState!.validate()) return;
    if (_password.text != _confirm.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
    
      // await AuthService.registerWithEmail(
      //   _email.text.trim(),
      //   _password.text,
      // );
await AuthService.registerWithEmail(
  _user.text.trim(),       // ✅ User-provided name
  _email.text.trim(),
  _password.text,
);
    
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => RegisterScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Signup failed: ${e.toString()}')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Widget _buildField(
    TextEditingController ctrl,
    String title,
    String hint, {
    bool obscure = false,
    Widget? suffixIcon,
    TextInputType type = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        TextFormField(
          controller: ctrl,
          obscureText: obscure,
          keyboardType: type,
          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 12, color: Colors.grey[400]),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blueAccent, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            suffixIcon: suffixIcon,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
            child: Column(
              children: [
                SizedBox(height: 16),
                Image.asset(
                  'assets/images/pul.jpeg',
                  width: 120,
                  height: 120,
                ),
                SizedBox(height: 16),
                Text(
                  'Pulse Post',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Please enter your details below',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildField(
                          _user,
                          'User Name',
                          'Enter your mobile User name',
                        ),
                        SizedBox(height: 16),
                        _buildField(
                          _email,
                          'Email Address',
                          'Enter your mobile Email Address',
                          type: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 16),
                        _buildField(
                          _password,
                          'Password',
                          'Enter your mobile Password',
                          obscure: !_showPwd,
                          suffixIcon: IconButton(
                            icon: Icon(_showPwd
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () =>
                                setState(() => _showPwd = !_showPwd),
                          ),
                        ),
                        SizedBox(height: 16),
                        _buildField(
                          _confirm,
                          'Confirm Password',
                          'Enter your mobile Password',
                          obscure: !_showConfirm,
                          suffixIcon: IconButton(
                            icon: Icon(_showConfirm
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () =>
                                setState(() => _showConfirm = !_showConfirm),
                          ),
                        ),
                        SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _onSignup,
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.blueAccent,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: _isLoading
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white),
                                  )
                                : Text(
                                    'Sign Up',
                                    style: TextStyle(fontSize: 16),
                                  ),
                          ),
                        ),
                        SizedBox(height: 16),
                        Divider(color: Colors.grey.shade300),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: TextStyle(color: Colors.black54),
                            ),
                            GestureDetector(
                              onTap: () =>
                                  Navigator.of(context).pushReplacementNamed('/login'),
                              child: Text(
                                'Login',
                                style: TextStyle(
                                  color: Colors.blueAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
