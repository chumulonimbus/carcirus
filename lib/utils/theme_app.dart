import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeApp {
  final ThemeData lightTheme = ThemeData(
    fontFamily: GoogleFonts.inter().fontFamily,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: Color(0xFF3DBC81)
    ),
    // primarySwatch: Colors.blue,
    appBarTheme: const AppBarTheme(
      foregroundColor: Colors.black,
      elevation: 2,
    ),

    // style elevated button global 
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF3DBC81),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),

      ),
    ),

    // style fillled button global
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Color(0xFF3DBC81),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6)
        ),
      )
    ),

    // text theme global
    textTheme: const TextTheme(
      // === DISPLAY ===
      // Digunakan untuk teks yang sangat besar dan singkat (misalnya angka di kalkulator)
      displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.bold),

      // === HEADLINE ===
      // Digunakan untuk judul halaman atau bagian yang penting
      headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600),

      // === TITLE ===
      // Digunakan untuk subjudul atau judul di dalam komponen seperti Card atau ListTile
      titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),

      // === BODY ===
      // Digunakan untuk teks paragraf atau konten utama
      bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.normal, letterSpacing: 0.5),
      bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.normal, letterSpacing: 0.25),
      bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.normal, letterSpacing: 0.4),

      // === LABEL ===
      // Digunakan untuk teks pada tombol (Button) atau teks kecil lainnya
      labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, letterSpacing: 1.25),
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500, letterSpacing: 0.5),
      labelSmall: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w500, letterSpacing: 1.5),
    ),

    // input decoration theme global
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: Colors.grey),
      border: OutlineInputBorder(),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFCBD5E1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF3DBC81)),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red),
      ),
      prefixIconColor: Colors.black,
      suffixIconColor: Colors.black,
    ),
  );
}