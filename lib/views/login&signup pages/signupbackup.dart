//  ithil 2 signup 1 adhym chythe 2 data storing with signup


// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:country_picker/country_picker.dart';
// // import 'package:intl/intl.dart';
// // import 'package:ziyaproject/service/authentication.dart'; 

// // class RegisterScreen extends StatefulWidget {
// //   @override
// //   _RegisterScreenState createState() => _RegisterScreenState();
// // }

// // class _RegisterScreenState extends State<RegisterScreen> {
// //   Country? selectedCountry;
// //   final _formKey = GlobalKey<FormState>();

// //   final _name = TextEditingController();
// //   final _email = TextEditingController();
// //   final _password = TextEditingController();
// //   final _confirmPassword = TextEditingController();
// //   final _mobile = TextEditingController();
// //   final _dob = TextEditingController();
// //   final _age = TextEditingController();
// //   final _state = TextEditingController();
// //   final _city = TextEditingController();
// //   final _pin = TextEditingController();
// //   final _qualification = TextEditingController();
// //   final _occupation = TextEditingController();
// //   final _referral = TextEditingController();

// //   String? gender;
// //   File? profilePic;

// //   Future<void> pickImage() async {
// //     final img = await ImagePicker().pickImage(source: ImageSource.gallery);
// //     if (img != null) setState(() => profilePic = File(img.path));
// //   }

// //   void _onDOBChanged(DateTime d) {
// //     _dob.text = DateFormat('yyyy-MM-dd').format(d);
// //     final now = DateTime.now();
// //     int years = now.year -
// //         d.year -
// //         ((now.month < d.month ||
// //                 (now.month == d.month && now.day < d.day))
// //             ? 1
// //             : 0);
// //     setState(() => _age.text = years.toString());
// //   }

// //   Future<void> submit() async {
// //     if (!_formKey.currentState!.validate()) return;

// //     if (_password.text != _confirmPassword.text) {
// //       ScaffoldMessenger.of(context)
// //         ..hideCurrentSnackBar()
// //         ..showSnackBar(
// //             SnackBar(content: Text('Passwords do not match')));
// //       return;
// //     }

// //     if (selectedCountry == null) {
// //       ScaffoldMessenger.of(context)
// //         ..hideCurrentSnackBar()
// //         ..showSnackBar(
// //             SnackBar(content: Text('Please select a country')));
// //       return;
// //     }

// //     try {
// //       final cred = await AuthService.registerWithEmail(
// //         _email.text.trim(),
// //         _password.text,
// //       );
// //       final user = cred.user!;
// //       await FirebaseFirestore.instance
// //           .collection('users')
// //           .doc(user.uid)
// //           .set({
// //         'name': _name.text,
// //         'email': _email.text,
// //         'mobile': _mobile.text,
// //         'dob': _dob.text,
// //         'age': int.tryParse(_age.text) ?? 0,
// //         'gender': gender,
// //         'country': selectedCountry!.displayName,
// //         'state': _state.text,
// //         'city': _city.text,
// //         'pin': _pin.text,
// //         'qualification': _qualification.text,
// //         'occupation': _occupation.text,
// //         'interests': [],
// //         'referral': _referral.text,
// //         'photoUrl': '',
// //         'createdAt': FieldValue.serverTimestamp(),
// //       });

// //       Navigator.of(context)
// //           .pushNamedAndRemoveUntil('/login', (route) => false);
// //     } on FirebaseAuthException catch (e) {
// //       ScaffoldMessenger.of(context)
// //         ..hideCurrentSnackBar()
// //         ..showSnackBar(
// //             SnackBar(content: Text(e.message ?? 'Signup failed')));
// //     } catch (e) {
// //       ScaffoldMessenger.of(context)
// //         ..hideCurrentSnackBar()
// //         ..showSnackBar(
// //             SnackBar(content: Text('Signup failed: $e')));
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext ctx) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[100],
// //       appBar: AppBar(
// //         backgroundColor: Colors.white,
// //         title: Text('Register your Account',
// //             style: TextStyle(color: Colors.black)),
// //       ),
// //       body: TextSelectionTheme(
// //       data: TextSelectionThemeData(
// //         cursorColor: Colors.blue,             
// //         selectionColor: Colors.blue.withOpacity(0.3), 
// //         selectionHandleColor: Colors.blue,     
// //       ),
      
// //       child: SingleChildScrollView(
// //         padding: EdgeInsets.all(16),
// //         child: Column(children: [
// //           // Avatar section
// //           Stack(alignment: Alignment.bottomRight, children: [
// //             CircleAvatar(
// //               radius: 60,
// //               backgroundColor: Colors.grey.shade300,
// //               backgroundImage:
// //                   profilePic != null ? FileImage(profilePic!) : null,
// //               child: profilePic == null
// //                   ? Icon(Icons.person, size: 60, color: Colors.blue)
// //                   : null,
// //             ),
// //             InkWell(
// //               onTap: pickImage,
// //               borderRadius: BorderRadius.circular(30),
// //               child: CircleAvatar(
// //                 radius: 20,
// //                 backgroundColor: Colors.white,
// //                 child:
// //                     Icon(Icons.camera_alt, size: 20, color: Colors.blue),
// //               ),
// //             ),
// //           ]),
// //           SizedBox(height: 20),
// //           Form(key: _formKey, child: Column(children: [
// //             _fieldCard(_buildText('Full Name', _name)),
// //             _fieldCard(_buildText('Email', _email, validator:(v)=> (v??'').contains('@')?null:'Invalid email')),
// //             _fieldCard(_buildPassword()),
// //             _fieldCard(_buildConfirmPassword()),
// //             _fieldCard(_buildMobileField()),
// //             _fieldCard(_buildDOBField(ctx)),
// //             _fieldCard(_buildText('Age', _age, readOnly: true)),
// //             _fieldCard(_buildGenderDropdown()),
// //             _fieldCard(_buildCountryPicker()),
// //             _fieldCard(_buildText('State', _state)),
// //             _fieldCard(_buildText('City', _city)),
// //             _fieldCard(_buildText('Pin Code', _pin, keyboard: TextInputType.number)),
// //             _fieldCard(_buildText('Qualification', _qualification)),
// //             _fieldCard(_buildText('Occupation', _occupation)),
// //             _fieldCard(_buildText('Referral Code (optional)', _referral, requiredField: false)),
// //             SizedBox(height: 20),
// //             ElevatedButton(onPressed: submit, style: blueWhiteStyle(), child: Text('Register')),
// //             SizedBox(height: 12),
// //             Row(mainAxisAlignment: MainAxisAlignment.center, children: [
// //               Text("Already have an account? "),
// //               GestureDetector(
// //                 onTap: () =>
// //                     Navigator.of(context).pushReplacementNamed('/login'),
// //                 child: Text('Login',
// //                     style: TextStyle(
// //                         color: Colors.blue, fontWeight: FontWeight.bold)),
// //               ),
// //             ]),
// //           ])),
// //         ]),
// //       ),
// //     ));
// //   }

// //   Widget _fieldCard(Widget child) {
// //     return Container(
// //       margin: EdgeInsets.only(bottom: 12),
// //       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(6),
// //         boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //       ),
// //       child: child,
// //     );
// //   }

// //   Widget _buildText(String label, TextEditingController ctrl,
// //           {String? Function(String?)? validator,
// //           TextInputType keyboard = TextInputType.text,
// //           bool requiredField = true,
// //           bool readOnly = false}) {
// //     return TextFormField(
// //       controller: ctrl,
// //       readOnly: readOnly,
// //       decoration: InputDecoration(labelText: label, border: InputBorder.none),
// //       validator: validator ??
// //           (requiredField ? (v) => v == null || v.isEmpty ? 'Required' : null : null),
// //       keyboardType: keyboard,
// //     );
// //   }

// //   Widget _buildPassword() {
// //     return TextFormField(
// //       controller: _password,
// //       obscureText: true,
// //       decoration:
// //           InputDecoration(labelText: 'Password', border: InputBorder.none),
// //       validator: (v) => v == null || v.length < 6 ? 'Min 6 characters' : null,
// //     );
// //   }

// //   Widget _buildConfirmPassword() {
// //     return TextFormField(
// //       controller: _confirmPassword,
// //       obscureText: true,
// //       decoration: InputDecoration(labelText: 'Confirm Password', border: InputBorder.none),
// //       validator: (v) => v == null || v.length < 6 ? 'Min 6 characters' : null,
// //     );
// //   }

// //   Widget _buildMobileField() {
// //     return Row(children: [
// //       Expanded(
// //         child: TextFormField(
// //           controller: _mobile,
// //           keyboardType: TextInputType.phone,
// //           decoration:
// //               InputDecoration(labelText: 'Mobile Number', border: InputBorder.none),
// //           validator: (v) => v == null || v.length < 10 ? 'Invalid mobile' : null,
// //         ),
// //       ),
// //       SizedBox(width: 8),
// //       ElevatedButton(
// //         style: blueWhiteStyle(),
// //         onPressed: () => ScaffoldMessenger.of(context)
// //             .showSnackBar(SnackBar(content: Text('Send OTP clicked'))),
// //         child: Text('Send OTP'),
// //       ),
// //     ]);
// //   }

// //   Widget _buildDOBField(BuildContext ctx) {
// //     return TextFormField(
// //       controller: _dob,
// //       readOnly: true,
// //       decoration:
// //           InputDecoration(labelText: 'DOB', border: InputBorder.none),
// //       validator: (v) => v == null || v.isEmpty ? 'Required' : null,
// //       onTap: () async {
// //         final d = await showDatePicker(
// //             context: ctx,
// //             initialDate: DateTime(2000),
// //             firstDate: DateTime(1900),
// //             lastDate: DateTime.now());
// //         if (d != null) _onDOBChanged(d);
// //       },
// //     );
// //   }

// //   Widget _buildGenderDropdown() {
// //     return DropdownButtonFormField<String>(
// //       decoration:
// //           InputDecoration(labelText: 'Gender', border: InputBorder.none),
// //       value: gender,
// //       items: ['Male', 'Female', 'Other']
// //           .map((g) => DropdownMenuItem(value: g, child: Text(g)))
// //           .toList(),
// //       validator: (v) => v == null ? 'Required' : null,
// //       onChanged: (v) => setState(() => gender = v),
// //     );
// //   }

// //   Widget _buildCountryPicker() {
// //     return InkWell(
// //       onTap: () => showCountryPicker(
// //           context: context,
// //           showPhoneCode: false,
// //           onSelect: (c) => setState(() => selectedCountry = c)),
// //       child: InputDecorator(
// //         decoration:
// //             InputDecoration(labelText: 'Country', border: InputBorder.none),
// //         child: Text(selectedCountry?.displayNameNoCountryCode ?? 'Select country'),
// //       ),
// //     );
// //   }

// //   ButtonStyle blueWhiteStyle() => ElevatedButton.styleFrom(
// //         backgroundColor: Colors.blue,
// //         foregroundColor: Colors.white,
// //       );
// // }


// ------------------------------------------------------------------------------------------------------------------
























// import 'dart:io';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:country_picker/country_picker.dart';
// import 'package:intl/intl.dart';

// class RegisterScreen extends StatefulWidget {
//   @override
//   _RegisterScreenState createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen>
//     with SingleTickerProviderStateMixin {
//   late final TabController _tabController;
//   final _formKey = GlobalKey<FormState>();

//   File? profilePic;
//   Country? selectedCountry;
//   String? gender;

//   final _name = TextEditingController();
//   final _email = TextEditingController();
//   final _mobile = TextEditingController();
//   final _dob = TextEditingController();
//   final _age = TextEditingController();
//   final _state = TextEditingController();
//   final _city = TextEditingController();
//   final _pin = TextEditingController();
//   final _qualification = TextEditingController();
//   final _occupation = TextEditingController();
//   final _referral = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   Future<void> pickImage() async {
//     final img = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (img != null) setState(() => profilePic = File(img.path));
//   }

//   void _onDOBChanged(DateTime d) {
//     _dob.text = DateFormat('yyyy-MM-dd').format(d);
//     final now = DateTime.now();
//     int years = now.year -
//         d.year -
//         ((now.month < d.month ||
//                 (now.month == d.month && now.day < d.day))
//             ? 1
//             : 0);
//     _age.text = years.toString();
//   }

//   InputDecoration _inputDecoration(String hint,
//           {Widget? suffixIcon}) =>
//       InputDecoration(
//         hintText: hint,
//         hintStyle: TextStyle(fontSize: 12, color: Colors.grey[400]),
//         suffixIcon: suffixIcon,
//         border: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
//             borderRadius: BorderRadius.circular(6)),
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
//             borderRadius: BorderRadius.circular(6)),
//         focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.blueAccent, width: 1),
//             borderRadius: BorderRadius.circular(6)),
//         contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//       );

//   Widget _fieldLabel(String label) => Align(
//         alignment: Alignment.centerLeft,
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 4),
//           child: Text(label,
//               style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87)),
//         ),
//       );

//   Widget _buildField(
//           TextEditingController ctrl, String label, String hint,
//           {TextInputType keyboard = TextInputType.text,
//           bool readOnly = false,
//           VoidCallback? onTap,
//           Widget? suffixIcon}) =>
//       Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         _fieldLabel(label),
//         TextFormField(
//           controller: ctrl,
//           readOnly: readOnly,
//           keyboardType: keyboard,
//           onTap: onTap,
//           validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
//           decoration: _inputDecoration(hint, suffixIcon: suffixIcon),
//         ),
//         SizedBox(height: 12),
//       ]);

//  void _onContinue() async {
//   if (_formKey.currentState!.validate()) {
//   Navigator.pushReplacementNamed(context, '/login');
// }

//   final user = FirebaseAuth.instance.currentUser;
//   if (user == null) return;

//   try {
//     await FirebaseFirestore.instance
//       .collection('users')
//       .doc(user.uid)
//       .set({
//         'fullName': _name.text.trim(),
//         'mobile': _mobile.text.trim(),
//         'dob': _dob.text.trim(),
//         'age': int.tryParse(_age.text) ?? 0,
//         'gender': gender,
//         'country': selectedCountry?.displayName ?? '',
//         'state': _state.text.trim(),
//         'city': _city.text.trim(),
//         'pin': _pin.text.trim(),
//         'qualification': _qualification.text.trim(),
//         'occupation': _occupation.text.trim(),
//         'referral': _referral.text.trim(),
//       }, SetOptions(merge: true)); 
//     Navigator.pushReplacementNamed(context, '/home');
//   } catch (e) {
//     ScaffoldMessenger.of(context)
//       .showSnackBar(SnackBar(content: Text('Error saving profile: $e')));
//   }
// }


//   Widget _sectionContainer({required List<Widget> children}) =>
//       Container(
//         padding: EdgeInsets.all(16),
//         margin: EdgeInsets.only(bottom: 20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(8),
//           boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
//         ),
//         child: Column(children: children),
//       );

//   @override
//   Widget build(BuildContext ctx) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         title: Text('Sign Up',
//             style:
//                 TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
//         // elevation: 1,
//         leading: BackButton(color: Colors.black),
//         bottom: TabBar(
//           controller: _tabController,
//           tabs: [
//             Tab(text: 'Personal Info'),
//             Tab(text: 'Interests'),
//             Tab(text: 'Verify'),
//           ],
//           labelColor: Colors.blueAccent,
//           unselectedLabelColor: Colors.grey,
//           indicatorColor: Colors.blueAccent,
//         ),
//       ),
//       body: TabBarView(controller: _tabController, children: [
//         SingleChildScrollView(
//           padding: EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(children: [
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text('Create Account',
//                     style:
//                         TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               ),
//               SizedBox(height: 16),
           


//               _sectionContainer(children: [
//                 Center(
//                   child: Stack(
//                     alignment: Alignment.bottomRight,
//                     children: [
//                       CircleAvatar(
//                         radius: 50,
//                         backgroundColor: Colors.grey[200],
//                         backgroundImage:
//                             profilePic != null ? FileImage(profilePic!) : null,
//                         child:
//                             profilePic == null ? Icon(Icons.person_3_outlined, size: 50,color: Colors.grey,) : null,
//                       ),
//                       InkWell(
//                         onTap: pickImage,
//                         child: CircleAvatar(
//                             radius: 16,
//                             backgroundColor: Colors.white,
//                             child: Icon(Icons.edit, size: 18,color:Colors.black)),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 _buildField(_name, 'Full Name', 'Enter your full name'),
//                 _buildField(_email, 'Email', 'Enter your email',
//                     keyboard: TextInputType.emailAddress),
//                 _fieldLabel('Mobile Number'),
//                 Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   Expanded(
//                     child: TextFormField(
//                       controller: _mobile,
//                       keyboardType: TextInputType.phone,
//                       decoration: _inputDecoration('Enter mobile number'),
//                       validator: (v) =>
//                           v == null || v.length < 10 ? 'Invalid mobile' : null,
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                     SizedBox(
//                             width: 98,
//                             height: 55,
//                             child: OutlinedButton(
//                               style: OutlinedButton.styleFrom(
//                                 backgroundColor: Colors.white,
//                                 side: BorderSide(color: Colors.grey[300]!),
//                                 padding: EdgeInsets.zero,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(4), 
//                                 ),
//                               ),
//                               onPressed: () {},
//                               child: Text(
//                                 'Sent OTP',
//                                 style: TextStyle(color: Colors.grey[700], fontSize: 12),
//                                 textAlign: TextAlign.center,
//                               ),
//                             ),
//                           ),

//                 ]),
//                 SizedBox(height: 12),
//                 _fieldLabel('Date of Birth'),
//                 TextFormField(
//                   controller: _dob,
//                   readOnly: true,
//                   decoration: _inputDecoration(
//                       'Select date', suffixIcon: Icon(Icons.calendar_today)),
//                   validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
//                   onTap: () async {
//                     final d = await showDatePicker(
//                         context: ctx,
//                         initialDate: DateTime(2000),
//                         firstDate: DateTime(1900),
//                         lastDate: DateTime.now());
//                     if (d != null) _onDOBChanged(d);
//                   },
//                 ),
//                 SizedBox(height: 12),
//                 _buildField(_age, 'Age', 'Auto‑calculated',
//                     keyboard: TextInputType.number),
//                 _fieldLabel('Gender'),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select gender'),
//                   value: gender,
//                   items: ['Male', 'Female', 'Other']
//                       .map((g) => DropdownMenuItem(value: g, child: Text(g)))
//                       .toList(),
//                   onChanged: (v) => setState(() => gender = v),
//                   validator: (v) => v == null ? 'Required' : null,
//                 ),
//               ]),

              
//               _sectionContainer(children: [
//                 Row(
//                   children: [
                    
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _fieldLabel('Country'),
//                           GestureDetector(
//                             onTap: () => showCountryPicker(
//                               context: context,
//                               showPhoneCode: true,
//                               onSelect: (c) => setState(() => selectedCountry = c),
//                             ),
//                             child: AbsorbPointer(
//                               child: TextFormField(
//                                 decoration: _inputDecoration(
//                                   selectedCountry?.displayName ?? 'Select country',
//                                   suffixIcon: Icon(Icons.arrow_drop_down),
//                                 ),
//                                 validator: (_) =>
//                                     selectedCountry == null ? 'Required' : null,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     SizedBox(width: 8),

                   
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _fieldLabel('State'),
//                           TextFormField(
//                             controller: _state,
//                             decoration: _inputDecoration('Enter your state'),
//                             validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: 12),
//                 Row(children: [
//                   Expanded(
//                       child: _buildField(_city, 'City', 'Enter city')),
//                   SizedBox(width: 8),
//                   Expanded(
//                       child: _buildField(
//                           _pin, 'Pin Code', 'Enter pin code',
//                           keyboard: TextInputType.number)),
//                 ]),
//               ]),

            
//               _sectionContainer(children: [
//                 _buildField(
//                     _qualification, 'Qualification', 'Enter qualification'),
//                 _buildField(_occupation, 'Occupation', 'Enter occupation'),
//                 _buildField(_referral, 'Referral Code (Optional)',
//                     'Enter referral code'),
//               ]),

//               SizedBox(
//                 width: 300,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(4), 
//                                 ),
//                       backgroundColor: Colors.blueAccent,
//                       foregroundColor: Colors.white,
//                       padding: EdgeInsets.symmetric(vertical: 16)),
//                   onPressed: _onContinue,
//                   child: Text('Continue'),
//                 ),
//               ),
//               SizedBox(height: 16),
//             ]),
//           ),
//         ),
//         Center(child: Text('Interests Page')),
//         Center(child: Text('Verify Page ')),
//       ]),
//     );
//   }
// }
