import 'package:flutter/material.dart';
import 'pages/splash_screen.dart'; // Make sure this file exists
import 'package:flutter/foundation.dart' show kIsWeb; 
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart'; 
import 'package:sqflite/sqflite.dart'; 
import 'package:google_fonts/google_fonts.dart'; 

// --- THIS FUNCTION IS THE ENTRY POINT ---
void main() async { 
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
 
  runApp(BucketListApp()); 
}
// --- END OF FUNCTION ---

class BucketListApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // --- Define a base theme ---
    final baseTheme = ThemeData(
      primarySwatch: Colors.cyan, 
      brightness: Brightness.light,
      
      scaffoldBackgroundColor: Colors.cyan[50], 
      
      appBarTheme: AppBarTheme(
        elevation: 4.0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white, 
        ),
        iconTheme: IconThemeData(
          color: Colors.white, 
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.cyan[600], 
        foregroundColor: Colors.white,
        elevation: 5.0,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bucket List',
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(baseTheme.textTheme),
      ),
      home: SplashScreen(), 
    );
  }
}