import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import the Google Fonts package
import 'package:weather_app/screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // We get the base text theme to apply our custom font to it.
    final baseTextTheme = Theme.of(context).textTheme;

    // Define our primary color for consistency
    const Color primaryPurple = Color(0xFFCE93D8); // This is Colors.purple[200]
    const Color darkerPurple = Color(0xFFAB47BC); // This is Colors.purple[400] for contrast

    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        useMaterial3: true,

        // 1. DESIGN - COLOR SCHEME:
        // Using a very light purple as the seed.
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryPurple,
          brightness: Brightness.light,
          primary: darkerPurple, // Use the darker purple for active elements
        ),

        // 2. DESIGN - FONT:
        // We set the default font for the entire app to "Poppins".
        textTheme: GoogleFonts.poppinsTextTheme(baseTextTheme).copyWith(
          bodyMedium: GoogleFonts.poppins(textStyle: baseTextTheme.bodyMedium),
        ),

        // 3. DESIGN - APP BAR:
        // We style the AppBar to perfectly match our new light purple theme.
        appBarTheme: AppBarTheme(
          backgroundColor: darkerPurple, // Use the darker purple for the AppBar
          foregroundColor: Colors.white, // White color for the title text and icons
          elevation: 2,
          centerTitle: true,
          titleTextStyle: GoogleFonts.poppins( // Use the Poppins font for the title
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),

        // 4. DESIGN - BUTTONS:
        // This ensures your buttons also use the purple theme.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: darkerPurple, // Use the darker purple for buttons
            foregroundColor: Colors.white, // White text on buttons
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const WeatherScreen(),
    );
  }
}
