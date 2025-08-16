// import 'package:flutter/material.dart';


// Widget _buildText(String label, TextEditingController ctrl,
//       {String? Function(String?)? validator,
//       TextInputType keyboard = TextInputType.text,
//       bool requiredField = true,
//       bool readOnly = false}) =>
//       Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: TextFormField(
//           controller: ctrl,
//           readOnly: readOnly,
//           decoration: InputDecoration(labelText: label),
//           validator: validator ??
//               (requiredField ? (v) => v!.isEmpty ? 'Required' : null : null),
//           keyboardType: keyboard,
//         ),
//       );

//   Widget _buildPassword() => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: TextFormField(
//           controller: _password,
//           decoration: InputDecoration(labelText: 'Password'),
//           obscureText: true,
//           validator: (v) =>
//               v == null || v.length < 6 ? 'Min 6 characters' : null,
//         ),
//       );

//   Widget _buildConfirmPassword() => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: TextFormField(
//           controller: _confirmPassword,
//           decoration: InputDecoration(labelText: 'Confirm Password'),
//           obscureText: true,
//           validator: (v) =>
//               v == null || v.length < 6 ? 'Min 6 characters' : null,
//         ),
//       );

//   Widget _buildMobileField() => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: Row(children: [
//           Expanded(
//             child: TextFormField(
//               controller: _mobile,
//               decoration: InputDecoration(labelText: 'Mobile Number'),
//               validator: (v) => v!.length < 10 ? 'Invalid mobile' : null,
//               keyboardType: TextInputType.phone,
//             ),
//           ),
//           SizedBox(width: 8),
//           ElevatedButton(
//             onPressed: () {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Send OTP clicked')),
//               );
//             },
//             child: Text('Send OTP'),
//           ),
//         ]),
//       );

//   Widget _buildOTPPlaceholder() => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: Row(children: [
//           Icon(Icons.lock, color: Colors.grey),
//           SizedBox(width: 8),
//           Text('Static OTP Placeholder', style: TextStyle(color: Colors.grey)),
//         ]),
//       );

//   Widget _buildDOBField(BuildContext ctx) => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: TextFormField(
//           controller: _dob,
//           decoration: InputDecoration(labelText: 'DOB'),
//           readOnly: true,
//           onTap: () async {
//             final d = await showDatePicker(
//               context: ctx,
//               initialDate: DateTime(2000),
//               firstDate: DateTime(1900),
//               lastDate: DateTime.now(),
//             );
//             if (d != null) _onDOBChanged(d);
//           },
//           validator: (v) => v!.isEmpty ? 'Required' : null,
//         ),
//       );

//   Widget _buildGenderDropdown() => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: DropdownButtonFormField<String>(
//           value: gender,
//           decoration: InputDecoration(labelText: 'Gender'),
//           items: ['Male', 'Female', 'Other']
//               .map((g) => DropdownMenuItem(value: g, child: Text(g)))
//               .toList(),
//           onChanged: (v) => setState(() => gender = v),
//           validator: (v) => v == null ? 'Required' : null,
//         ),
//       );

//   Widget _buildCountryPicker() => Padding(
//         padding: EdgeInsets.only(bottom: 12),
//         child: InkWell(
//           onTap: () => showCountryPicker(
//             context: context,
//             showPhoneCode: false,
//             onSelect: (c) => setState(() => selectedCountry = c),
//           ),
//           child: InputDecorator(
//             decoration: InputDecoration(labelText: 'Country'),
//             child: Text(
//               selectedCountry?.displayNameNoCountryCode ?? 'Select country',
//             ),
//           ),
//         ),
//       );
// }
