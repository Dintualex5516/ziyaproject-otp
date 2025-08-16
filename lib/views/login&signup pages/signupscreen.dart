
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:country_picker/country_picker.dart';
import 'package:intl/intl.dart';
import 'package:ziyaproject/service/authentication.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ziyaproject/widgets/map.dart';
import 'package:ziyaproject/widgets/otp.dart'; 
import 'package:firebase_auth/firebase_auth.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _formKey = GlobalKey<FormState>();

  File? profilePic;
  String? gender;
  bool termsAccepted = false;

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _mobile = TextEditingController();
  final _dob = TextEditingController();
  final _age = TextEditingController();
  final _qualification = TextEditingController();
  final _occupation = TextEditingController();
  final _referral = TextEditingController();
  final _location = TextEditingController();
  final _address = TextEditingController();

  String? selectedQualification;
bool showManualQualificationField = false;


  final List<String> qualifications = [
    '10th',
    '12th',
    'Diploma',
    'Bachelors',
    'Masters',
    'others'
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img != null) setState(() => profilePic = File(img.path));
  }

  void _onDOBChanged(DateTime d) {
    final now = DateTime.now();
    int years = now.year -
        d.year -
        ((now.month < d.month || (now.month == d.month && now.day < d.day))
            ? 1
            : 0);

    if (years < 16) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Cannot register. You are under age.")),
      );
      _dob.clear();
      _age.clear();
    } else {
      _dob.text = DateFormat('yyyy-MM-dd').format(d);
      _age.text = years.toString();
    }
  }

  InputDecoration _inputDecoration(String hint, {Widget? suffixIcon}) =>
      InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 12, color: Colors.grey[400]),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
            borderRadius: BorderRadius.circular(6)),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
            borderRadius: BorderRadius.circular(6)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blueAccent, width: 1),
            borderRadius: BorderRadius.circular(6)),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      );

  Widget _fieldLabel(String label) => Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87)),
        ),
      );

  Widget _buildField(TextEditingController ctrl, String label, String hint,
          {TextInputType keyboard = TextInputType.text,
          bool readOnly = false,
          VoidCallback? onTap,
          Widget? suffixIcon}) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _fieldLabel(label),
        TextFormField(
          controller: ctrl,
          readOnly: readOnly,
          keyboardType: keyboard,
          onTap: onTap,
          validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
          decoration: _inputDecoration(hint, suffixIcon: suffixIcon),
        ),
        SizedBox(height: 12),
      ]);

// void _onContinue() {
//     if (!_formKey.currentState!.validate()) return;
//     if (!termsAccepted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please accept the Terms & Conditions.")),
//       );
//       return;
//     }
//     Navigator.pushReplacementNamed(context, '/login');
//   }



  void _onContinue() async {
  if (!_formKey.currentState!.validate()) return;

  if (!termsAccepted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Please accept the Terms & Conditions.")),
    );
    return;
  }

  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("User not authenticated")),
      );
      return;
    }

    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': _name.text.trim(),
      'email': _email.text.trim(),
      'phone': _mobile.text.trim(), // ✅ Saving verified mobile number
      'dob': _dob.text.trim(),
      'age': _age.text.trim(),
      'gender': gender,
      'qualification': _qualification.text.trim(),
      'occupation': _occupation.text.trim(),
      'referralCode': _referral.text.trim(),
      'location': _location.text.trim(),
      'address': _address.text.trim(),
      'hasSeenSocialFollow': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    Navigator.pushReplacementNamed(context, '/login');
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Registration failed: ${e.toString()}")),
    );
  }
}


  Widget _sectionContainer({required List<Widget> children}) => Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Column(children: children),
      );

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text('Sign Up',
            style:
                TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        leading: BackButton(color: Colors.black),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Personal Info'),
            Tab(text: 'Interests'),
            Tab(text: 'Verify'),
          ],
          labelColor: Colors.blueAccent,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blueAccent,
        ),
      ),
      body: TabBarView(controller: _tabController, children: [
        SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Create Account',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 16),
              _sectionContainer(children: [
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[200],
                        backgroundImage:
                            profilePic != null ? FileImage(profilePic!) : null,
                        child: profilePic == null
                            ? Icon(Icons.person_3_outlined,
                                size: 50, color: Colors.grey)
                            : null,
                      ),
                      InkWell(
                        onTap: pickImage,
                        child: CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.edit, size: 18, color: Colors.black)),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                _buildField(_name, 'Full Name', 'Enter your full name'),
                // _buildField(_email, 'Email', 'Enter your email',
                //     keyboard: TextInputType.emailAddress),
                // _buildField(_mobile, 'Mobile Number', 'Enter mobile number',
                //     keyboard: TextInputType.phone),



     _buildField(_email, 'Email', 'Enter your email',
                    keyboard: TextInputType.emailAddress),
                PhoneOtpVerificationField(
              phoneController: _mobile,
              onVerified: (success) {
                print('OTP verified? $success');
              },
    ),

                _fieldLabel('Date of Birth'),
                TextFormField(
                  controller: _dob,
                  readOnly: true,
                  decoration: _inputDecoration(
                      'Select date', suffixIcon: Icon(Icons.calendar_today)),
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                  onTap: () async {
                    final d = await showDatePicker(
                        context: ctx,
                        initialDate: DateTime(2000),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now());
                    if (d != null) _onDOBChanged(d);
                  },
                ),
                SizedBox(height: 12),
                _buildField(_age, 'Age', 'Auto-calculated',
                    keyboard: TextInputType.number),
                _fieldLabel('Gender'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: RadioListTile<String>(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text("Male", style: TextStyle(fontSize: 13)),
                        value: "Male",
                        groupValue: gender,
                        activeColor: Colors.blue,
                        onChanged: (v) => setState(() => gender = v),
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text("Female", style: TextStyle(fontSize: 13)),
                        value: "Female",
                        groupValue: gender,
                        activeColor: Colors.blue,
                        onChanged: (v) => setState(() => gender = v),
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text("Other", style: TextStyle(fontSize: 13)),
                        value: "Other",
                        groupValue: gender,
                        activeColor: Colors.blue,
                        onChanged: (v) => setState(() => gender = v),
                      ),
                    ),
                  ],
                ),

                if (gender == null)
                  Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Please select gender",
                              style: TextStyle(
                                  color: Colors.red, fontSize: 12)))),

                                  SizedBox(height: 12),
                              _buildField(
  _location,
  'Location',
  'Tap to select location',
  readOnly: true,
  onTap: () async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DummyMapScreen(
          onLocationPicked: (selectedLocation) {
            _location.text = selectedLocation;
          },
        ),
      ),
    );
  },
  suffixIcon: Container(
    margin: EdgeInsets.only(right: 6),
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(6),
    ),
    child: IconButton(
      icon: Icon(Icons.location_on, color: Colors.white, size: 20),
      onPressed: () async {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DummyMapScreen(
              onLocationPicked: (selectedLocation) {
                _location.text = selectedLocation;
              },
            ),
          ),
        );
      },
    ),
  ),
),
SizedBox(height: 12),
_buildField(_address, 'Full Address', 'Enter your full address'),
            
              ]),
          

_sectionContainer(children: [
  _fieldLabel('Qualification'),

  if (!showManualQualificationField)
    DropdownButtonFormField<String>(
      value: selectedQualification,
      decoration: _inputDecoration('Select qualification'),
      items: qualifications
          .map((q) => DropdownMenuItem(value: q, child: Text(q)))
          .toList(),
      onChanged: (val) {
        setState(() {
          selectedQualification = val;
          if (val?.toLowerCase() == 'others') {
            showManualQualificationField = true;
            _qualification.clear();
          } else {
            showManualQualificationField = false;
            _qualification.text = val ?? '';
          }
        });
      },
      validator: (v) =>
          _qualification.text.isEmpty ? 'Qualification is required' : null,
    ),

  if (showManualQualificationField)
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _qualification,
          decoration: _inputDecoration('Enter your qualification'),
          validator: (v) =>
              v == null || v.isEmpty ? 'Qualification is required' : null,
        ),
        SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              setState(() {
                showManualQualificationField = false;
                selectedQualification = null;
                _qualification.clear();
              });
            },
            child: Text('Back to dropdown',
                style: TextStyle(color: Colors.blueAccent)),
          ),
        )
      ],
    ),

  SizedBox(height: 12),
  _buildField(_occupation, 'Occupation', 'Enter occupation'),
  _buildField(_referral, 'Referral Code (Optional)', 'Enter referral code'),
]),


              Row(
                children: [
                  Checkbox(
                    value: termsAccepted,
                    onChanged: (val) =>
                        setState(() => termsAccepted = val ?? false),
                  ),
                  Flexible(
                    child: GestureDetector(
                      onTap: () => launchUrl(
                          Uri.parse("https://example.com/terms"),
                          mode: LaunchMode.externalApplication),
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(text: 'I accept the '),
                          TextSpan(
                              text: 'Terms & Conditions',
                              style: TextStyle(
                                  color: Colors.blueAccent,
                                  decoration: TextDecoration.underline))
                        ]),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 300,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _onContinue,
                  child: Text('Continue'),
                ),
              ),
              SizedBox(height: 16),
            ]),
          ),
        ),
        Center(child: Text('Interests Page')),
        Center(child: Text('Verify Page ')),
      ]),
    );
  }
}


























