// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'home.dart';
// import 'sign_up_screen.dart';
//
// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});
//
//   @override
//   _SignInScreenState createState() => _SignInScreenState();
// }
//
// class _SignInScreenState extends State<SignInScreen> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _auth = FirebaseAuth.instance;
//
//   String errorMessage = '';
//
//   Future<void> _signIn() async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//       );
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const BioSafetyCabinetControl()),
//       );
//     } on FirebaseAuthException catch (e) {
//       setState(() {
//         errorMessage = e.message ?? 'An unknown error occurred.';
//       });
//     }
//   }
//
//   Future<void> _signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//
//       if (googleUser == null) {
//         setState(() {
//           errorMessage = "Sign-in was canceled by the user.";
//         });
//         return;
//       }
//
//       final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
//
//       final OAuthCredential credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       UserCredential userCredential = await _auth.signInWithCredential(credential);
//
//       // Save user data if new user
//       if (userCredential.additionalUserInfo?.isNewUser ?? false) {
//         User? user = userCredential.user;
//         if (user != null) {
//           await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
//             'name': user.displayName?.split(' ').first ?? '',
//             'surname': user.displayName?.split(' ').last ?? '',
//             'email': user.email ?? '',
//           });
//         }
//       }
//
//
//       // final OAuthCredential credential = GoogleAuthProvider.credential(
//       //   accessToken: googleAuth.accessToken,
//       //   idToken: googleAuth.idToken,
//       // );
//
//       await _auth.signInWithCredential(credential);
//
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const BioSafetyCabinetControl()),
//       );
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Error during Google Sign-In: ${e.toString()}';
//       });
//     }
//   }
//
//   Future<void> _signInWithApple() async {
//     setState(() {
//       errorMessage = "Sign In with Apple not implemented yet!";
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sign In'),
//         backgroundColor: isDarkMode ? const Color(0xFF202C33) : Colors.white,
//         foregroundColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//       ),
//       body: Container(
//         color: isDarkMode ? const Color(0xFF202C33) : const Color(0xFFFFFFFF),
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start, // Fix layout compression
//             crossAxisAlignment: CrossAxisAlignment.stretch, // Expand widgets horizontally
//             children: [
//               TextField(
//                 controller: _emailController,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'Email',
//                   hintText: 'example@example.com',
//                   hintStyle: TextStyle(color: isDarkMode ? Colors.white54 : Colors.grey),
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
//               TextField(
//                 controller: _passwordController,
//                 obscureText: true,
//                 style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF202C33)),
//                 decoration: InputDecoration(
//                   labelText: 'Password',
//                   hintText: 'Password',
//                   hintStyle: TextStyle(color: isDarkMode ? Colors.white54 : Colors.grey),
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
//               ElevatedButton(
//                 onPressed: _signIn,
//                 style: ElevatedButton.styleFrom(
//                   foregroundColor: isDarkMode ? const Color(0xFF202C33) : const Color(0xFFFFFFFF),
//                   backgroundColor: isDarkMode ? const Color(0xFFFFFFFF) : const Color(0xFF202C33),
//                 ),
//                 child: const Text('Log In'),
//               ),
//               const SizedBox(height: 10),
//               TextButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const SignUpScreen()),
//                   );
//                 },
//                 style: TextButton.styleFrom(
//                   foregroundColor: isDarkMode ? Colors.white : const Color(0xFF202C33),
//                 ),
//                 child: const Text('Don’t have an account? Sign up'),
//               ),
//               const Divider(height: 40, thickness: 1),
//               const Text(
//                 'Or Sign In With',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 16),
//               ),
//               const Spacer(), // Pushes the row to the bottom
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   IconButton(
//                     icon: const Icon(Icons.g_mobiledata),
//                     color: isDarkMode ? Colors.white : const Color(0xFF202C33),
//                     iconSize: 60,
//                     onPressed: _signInWithGoogle,
//                   ),
//                   const SizedBox(width: 20),
//                   IconButton(
//                     icon: const Icon(Icons.apple),
//                     color: isDarkMode ? Colors.white : const Color(0xFF202C33),
//                     iconSize: 50,
//                     onPressed: _signInWithApple,
//                   ),
//                 ],
//               ),
//               if (errorMessage.isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 20),
//                   child: Text(
//                     errorMessage,
//                     textAlign: TextAlign.center,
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