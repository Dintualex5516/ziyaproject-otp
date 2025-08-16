import 'package:flutter/material.dart';



// ---------------------- Step 1: Forgot Password Screen ----------------------
class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  void sendOtp(BuildContext context) {
    final email = emailController.text.trim();
    if (email.isEmpty || !email.contains("@")) {
      ScaffoldMessenger.of(context).showSnackBar(
        _errorSnackbar("Please enter a valid email"),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OTPVerificationScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.grey.shade300, blurRadius: 10)
              ],
              borderRadius: BorderRadius.circular(16),
            ),
           child: Theme(
  data: Theme.of(context).copyWith(
    colorScheme: Theme.of(context).colorScheme.copyWith(primary: Colors.blue),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.blue,
      selectionColor: Color(0x553498DB), // semi-transparent blue
      selectionHandleColor: Colors.blue,
    ),
  ),
  child: Column(
    children: [
      const Text(
        'Forgot Password',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 20),
      TextField(
        controller: emailController,
        decoration: const InputDecoration(labelText: 'Registered Email'),
        keyboardType: TextInputType.emailAddress,
      ),
      const SizedBox(height: 20),
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: _blueButtonStyle(),
          onPressed: () => sendOtp(context),
          child: const Text("Send OTP"),
        ),
      ),
    ],
  ),
),

          ),
        ),
      ),
    );
  }
}

// ---------------------- Step 2: OTP Verification Screen ----------------------
class OTPVerificationScreen extends StatefulWidget {
  @override
  _OTPVerificationScreenState createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final TextEditingController otpController = TextEditingController();
  bool isValid = true;

  void verifyOtp() {
    final otp = otpController.text.trim();
    final isNumeric6Digits = RegExp(r'^\d{6}$');

    if (!isNumeric6Digits.hasMatch(otp)) {
      setState(() => isValid = false);
      ScaffoldMessenger.of(context).showSnackBar(
        _errorSnackbar("Please enter a valid 6-digit code"),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      _successSnackbar("Verified successfully"),
    );

    Future.delayed(const Duration(milliseconds: 800), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ResetPasswordScreen()),
      );
    });
  }

  SnackBar _errorSnackbar(String message) {
    return SnackBar(content: Text(message), backgroundColor: Colors.red);
  }

  SnackBar _successSnackbar(String message) {
    return SnackBar(content: Text(message), backgroundColor: Colors.green);
  }

  ButtonStyle _blueButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.grey.shade300, blurRadius: 10)
              ],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: Theme.of(context)
                    .colorScheme
                    .copyWith(primary: Colors.blue),
                textSelectionTheme: const TextSelectionThemeData(
                  cursorColor: Colors.blue,
                  selectionColor: Color(0x553498DB), // semi-transparent blue
                  selectionHandleColor: Colors.blue,
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'OTP Verification',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Enter OTP',
                      errorText: isValid ? null : '',
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: _blueButtonStyle(),
                      onPressed: verifyOtp,
                      child: const Text("Verify"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// ---------------------- Step 3: Reset Password Screen ----------------------
class ResetPasswordScreen extends StatefulWidget {
  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController pwdController = TextEditingController();
  final TextEditingController confirmPwdController = TextEditingController();

  String passwordStrength = "";

  void resetPassword() {
    final pwd = pwdController.text.trim();
    final confirmPwd = confirmPwdController.text.trim();

    if (pwd != confirmPwd) {
      _showError("Passwords do not match. Please enter correctly");
      return;
    }
    if (!RegExp(r'[A-Z]').hasMatch(pwd)) {
      _showError("Please add at least one capital letter");
      return;
    }
    if (!RegExp(r'[&@#]').hasMatch(pwd)) {
      _showError("Password must include at least one special character: & @ #");
      return;
    }
    if (pwd.length < 6) {
      _showError("Password should be at least 6 characters long");
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      _successSnackbar("Password reset successfully. Please log in"),
    );

    Future.delayed(const Duration(milliseconds: 1000), () {
      Navigator.popUntil(context, (route) => route.isFirst);
    });
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(_errorSnackbar(msg));
  }

  void evaluateStrength(String pwd) {
    String strength = "Weak";

    if (pwd.length >= 8 &&
        RegExp(r'[A-Z]').hasMatch(pwd) &&
        RegExp(r'[&@#]').hasMatch(pwd)) {
      strength = "Strong";
    } else if (pwd.length >= 6 &&
        (RegExp(r'[A-Z]').hasMatch(pwd) || RegExp(r'[&@#]').hasMatch(pwd))) {
      strength = "Medium";
    }

    setState(() {
      passwordStrength = strength;
    });
  }

  @override
  void initState() {
    super.initState();
    pwdController.addListener(() {
      evaluateStrength(pwdController.text);
    });
  }

  @override
  void dispose() {
    pwdController.dispose();
    confirmPwdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final blueTheme = Theme.of(context).copyWith(
      colorScheme: Theme.of(context).colorScheme.copyWith(primary: Colors.blue),
    );

    return Theme(
      data: blueTheme,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: const BackButton(),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, blurRadius: 10)
                ],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Reset Password',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: pwdController,
                    decoration: const InputDecoration(labelText: 'New Password'),
                    obscureText: true,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: confirmPwdController,
                    decoration: const InputDecoration(labelText: 'Confirm Password'),
                    obscureText: true,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: _blueButtonStyle(),
                      onPressed: resetPassword,
                      child: const Text("Submit"),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      passwordStrength.isEmpty ? "" : "Password Strength: $passwordStrength",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Password must contain:",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  _criteriaText("• At least 6 characters"),
                  _criteriaText("• At least one capital letter"),
                  _criteriaText("• At least one special character: & @ #"),
                  _criteriaText("• Confirm password must match"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _criteriaText(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}



// ---------------------- Button Style ----------------------
ButtonStyle _blueButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 14),
    textStyle: const TextStyle(fontSize: 16),
  );
}

// ---------------------- Snackbars ----------------------
SnackBar _errorSnackbar(String msg) {
  return SnackBar(
    content: Text(msg),
    backgroundColor: Colors.red,
  );
}

SnackBar _successSnackbar(String msg) {
  return SnackBar(
    content: Text(msg),
    backgroundColor: Colors.green,
  );
}
