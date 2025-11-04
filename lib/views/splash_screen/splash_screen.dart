// import 'package:flutter/material.dart';
// import 'package:animated_splash_screen/animated_splash_screen.dart';
// import 'package:page_transition/page_transition.dart';

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedSplashScreen(
//       splash: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             'assets/images/cost-reduction-expense-clip-art-worried-cartoon-thumbnail-removebg-preview.png',
//             height: 200,
//           ),
//           const SizedBox(height: 50),
//           const Text(
//             'Take control of your Budget',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: Color(0xFFF5FAE1),
//       nextScreen: SigninScreen(),
//       splashIconSize: 300,
//       duration: 4500,
//       animationDuration: Duration(seconds: 1),
//       splashTransition: SplashTransition.scaleTransition,
//       pageTransitionType: PageTransitionType.fade,
//     );
//   }
// }
