// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'home.dart';
// // Import your main control screen
//
// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});
//
//   @override
//   _SignUpScreenState createState() => _SignUpScreenState();
// }
//
// class _SignUpScreenState extends State<SignUpScreen> {
//   // Controllers for input fields
//   final _nameController = TextEditingController();
//   final _surnameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//
//   final _auth = FirebaseAuth.instance;
//   final _firestore = FirebaseFirestore.instance;
//
//   String errorMessage = '';
//
//   // Sign up method
//   Future<void> _signUp() async {
//     try {
//       // Check if passwords match
//       if (_passwordController.text.trim() == _confirmPasswordController.text.trim()) {
//         // Create user with email and password
//         UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );
//
//         // Save additional data to Firestore
//         await _firestore.collection('users').doc(userCredential.user?.uid).set({
//           'name': _nameController.text.trim(),
//           'surname': _surnameController.text.trim(),
//           'email': _emailController.text.trim(),
//         });
//
//         // Navigate to main screen (or wherever you want to go)
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const BioSafetyCabinetControl()),
//         );
//       } else {
//         setState(() {
//           errorMessage = 'Passwords do not match!';
//         });
//       }
//     } on FirebaseAuthException catch (e) {
//       setState(() {
//         errorMessage = e.message ?? 'An unknown error occurred.';
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sign Up'),
//         backgroundColor: isDarkMode ? const Color(0xFF202C33) : Colors.white,
//         foregroundColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//       ),
//       body: Container(
//         color: isDarkMode ? const Color(0xFF202C33) : const Color(0xFFFFFFFF),
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Name Field
//               TextField(
//                 controller: _nameController,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'First Name',
//                   labelStyle: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white54 : const Color(0xFF202C33)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   ),
//                 ),
//                 cursorColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//               ),
//               const SizedBox(height: 10),
//
//               // Surname Field
//               TextField(
//                 controller: _surnameController,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'Last Name',
//                   labelStyle: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white54 : const Color(0xFF202C33)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   ),
//                 ),
//                 cursorColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//               ),
//               const SizedBox(height: 10),
//
//               // Email Field
//               TextField(
//                 controller: _emailController,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'Email',
//                   labelStyle: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white54 : const Color(0xFF202C33)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   ),
//                 ),
//                 cursorColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//               ),
//               const SizedBox(height: 10),
//
//               // Password Field
//               TextField(
//                 controller: _passwordController,
//                 obscureText: true,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'Password',
//                   labelStyle: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white54 : const Color(0xFF202C33)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   ),
//                 ),
//                 cursorColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//               ),
//               const SizedBox(height: 10),
//
//               // Confirm Password Field
//               TextField(
//                 controller: _confirmPasswordController,
//                 obscureText: true,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'Confirm Password',
//                   labelStyle: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white54 : const Color(0xFF202C33)),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                   ),
//                 ),
//                 cursorColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//               ),
//               const SizedBox(height: 20),
//
//               // Sign Up Button
//               ElevatedButton(
//                 onPressed: _signUp,
//                 style: ElevatedButton.styleFrom(
//                   foregroundColor: isDarkMode ? Colors.black : Colors.white,
//                   backgroundColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//                 ),
//                 child: const Text('Sign Up'),
//               ),
//
//               // Error Message
//               if (errorMessage.isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 20),
//                   child: Text(
//                     errorMessage,
//                     style: TextStyle(
//                       color: isDarkMode ? Colors.redAccent : Colors.red,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }