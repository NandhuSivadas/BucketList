// import 'package:flutter/material.dart';
// import 'dart:async'; // --- THIS IS THE FIX ---
// import 'list_items.dart'; // Import your main list page
// import 'package:google_fonts/google_fonts.dart'; 
// import 'dart:ui'; // For the blurred background effect

// class SplashScreen extends StatefulWidget {
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateToHome();
//   }

//   _navigateToHome() async {
//     // Wait for 3.5 seconds to show off the design
//     await Future.delayed(Duration(milliseconds: 5000), () {}); 
    
//     Navigator.pushReplacement(
//       context,
//       // A nice fade transition to the next page
//       PageRouteBuilder(
//         pageBuilder: (context, animation, secondaryAnimation) => BucketListPage(),
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           return FadeTransition(
//             opacity: animation,
//             child: child,
//           );
//         },
//         transitionDuration: Duration(milliseconds: 1000),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         // The main background gradient
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               Color(0xFF15C1D4), // A bright cyan
//               Color(0xFF00A3B5), // A deeper cyan
//             ],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView( // Allows scrolling on small screens
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SizedBox(height: 40), // Top spacing
                
//                 // 1. The Suitcase Icon with white circle
//                 Container(
//                   padding: EdgeInsets.all(25),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.2),
//                         blurRadius: 20,
//                         offset: Offset(0, 10),
//                       )
//                     ],
//                   ),
//                   child: Icon(
//                     Icons.luggage_outlined, // Suitcase icon
//                     size: 70,
//                     color: Color(0xFF00A3B5),
//                   ),
//                 ),
//                 SizedBox(height: 30),
                
//                 // 2. The "Bucket List" Title
//                 Text(
//                   'Bucket List',
//                   style: GoogleFonts.poppins(
//                     fontSize: 42,
//                     fontWeight: FontWeight.w700, // Bold
//                     color: Colors.white,
//                     letterSpacing: 1.5,
//                   ),
//                 ),
//                 SizedBox(height: 20),
                
//                 // 3. The "Glass" Tagline
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(30),
//                   child: BackdropFilter(
//                     filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.25),
//                         borderRadius: BorderRadius.circular(30),
//                         border: Border.all(color: Colors.white.withOpacity(0.4), width: 1.5),
//                       ),
//                       child: Text(
//                         'Where Dreams Meet Reality',
//                         style: GoogleFonts.poppins(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 40),
                
//                 // 4. The Quote
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 40.0),
//                   child: Text(
//                     '"The world is a book, and those who do not travel read only one page."',
//                     textAlign: TextAlign.center,
//                     style: GoogleFonts.poppins(
//                       fontSize: 15,
//                       fontStyle: FontStyle.italic,
//                       color: Colors.white.withOpacity(0.9),
//                       height: 1.5,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   '- Saint Augustine',
//                   style: GoogleFonts.poppins(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//                 SizedBox(height: 60),
                
//                 // 5. The Loading Indicator
//                 CircularProgressIndicator(
//                   valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                 ),
//                 SizedBox(height: 40), // Bottom spacing
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }/




import 'package:flutter/material.dart';
import 'dart:async';
import 'list_items.dart'; // Import your main list page
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui'; // For the blurred background effect

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    // Wait for 5 seconds to show off the design
    await Future.delayed(Duration(milliseconds: 5000), () {});

    Navigator.pushReplacement(
      context,
      // A nice fade transition to the next page
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => BucketListPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: Duration(milliseconds: 1000),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        
        // --- THIS IS THE MODIFIED PART ---
        decoration: BoxDecoration(
          image: DecorationImage(
            // 1. Tell Flutter where to find your image
            image: AssetImage('assets/images/splash_bg.png'), // <--- Your image path
            
            // 2. Make the image cover the entire screen
            fit: BoxFit.cover,
            
            // 3. (Recommended) Add a dark overlay so white text is readable
            // Adjust the opacity (0.4) to make it darker or lighter
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.4), 
              BlendMode.darken,
            ),
          ),
        ),
        // --- END OF MODIFICATION ---

        child: Center(
          child: SingleChildScrollView( // Allows scrolling on small screens
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40), // Top spacing

                // 1. The Suitcase Icon with white circle
                Container(
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      )
                    ],
                  ),
                  child: Icon(
                    Icons.luggage_outlined, // Suitcase icon
                    size: 70,
                    color: Color(0xFF00A3B5), // You might want to change this color
                  ),
                ),
                SizedBox(height: 30),

                // 2. The "Bucket List" Title
                Text(
                  'Bucket List',
                  style: GoogleFonts.poppins(
                    fontSize: 42,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: 20),

                // 3. The "Glass" Tagline
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white.withOpacity(0.4), width: 1.5),
                      ),
                      child: Text(
                        'Where Dreams Meet Reality',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40),

                // 4. The Quote
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Text(
                    '"The world is a book, and those who do not travel read only one page."',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: Colors.white.withOpacity(0.9),
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '- Saint Augustine',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 60),

                // 5. The Loading Indicator
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                SizedBox(height: 40), // Bottom spacing
              ],
            ),
          ),
        ),
      ),
    );
  }
}